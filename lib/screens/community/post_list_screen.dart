import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/post.dart';
import '../../services/post_service.dart';
import '../../providers/app_state.dart';

class PostListScreen extends StatelessWidget {
  final String category;
  const PostListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final postService = PostService();

    return StreamBuilder<List<Post>>(
      stream: postService.streamPostsByCategory(category),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final list = snapshot.data!;
        if (list.isEmpty) {
          return const Center(child: Text("아직 글이 없습니다.\n첫 글을 남겨보세요!"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) {
            return _postCard(context, list[i]);
          },
        );
      },
    );
  }
}

Widget _postCard(BuildContext context, Post p) {
  final app = context.read<AppState>();
  final me = app.currentUser;
  final postService = PostService();

  final bool isLiked = p.likedUsers.contains(me?.uid);

  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFE5E7EB)),
    ),
    child: InkWell(
      onTap: () {
        Navigator.pushNamed(context, "/post-detail", arguments: p);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 작성자
          Text(
            p.nickname,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 6),

          // 내용
          Text(
            p.text,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Color(0xFF111827),
            ),
          ),

          // 이미지 있으면 표시
          if (p.imageUrl != null && p.imageUrl!.isNotEmpty) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(p.imageUrl!),
            ),
          ],

          const SizedBox(height: 12),

          // ❤️ 좋아요 / 💬 댓글 수
          Row(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () async {
                  await postService.toggleLike(
                    postId: p.id,
                    userId: me!.uid,
                  );
                },
                child: Row(
                  children: [
                    Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      size: 18,
                      color: isLiked ? Colors.red : Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text("${p.likeCount}"),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.chat_bubble_outline,
                  size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Text("${p.commentCount}"),
            ],
          ),

          const SizedBox(height: 4),
          Text(
            p.createdAt.toDate().toString(),
            style: const TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)),
          ),
        ],
      ),
    ),
  );
}
