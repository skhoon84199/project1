import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/post.dart';
import '../../services/comment_service.dart';
import '../../services/post_service.dart';
import '../../providers/app_state.dart';
import '../../models/comment.dart';

class PostDetailScreen extends StatefulWidget {
  final Post post;
  const PostDetailScreen({super.key, required this.post});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final _controller = TextEditingController();
  final _commentService = CommentService();
  final _postService = PostService();

  late Post currentPost;

  @override
  void initState() {
    super.initState();
    currentPost = widget.post;
  }

  Future<void> _sendComment() async {
    final app = context.read<AppState>();
    final user = app.currentUser;

    if (user == null) return;

    final text = _controller.text.trim();
    if (text.isEmpty) return;

    await _commentService.addComment(
      postId: currentPost.id,
      text: text,
      userId: user.uid,
      nickname: user.nickname,
    );

    _controller.clear();
  }

  Future<void> _deleteComment(Comment c) async {
    final app = context.read<AppState>();
    final user = app.currentUser;
    if (user == null || user.uid != c.userId) return;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("댓글 삭제"),
          content: const Text("댓글을 삭제할까요?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text("취소"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text("삭제", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (ok == true) {
      await _commentService.deleteComment(c.id, currentPost.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final post = currentPost;
    final app = context.watch<AppState>();
    final me = app.currentUser;

    final isMyPost = me != null && me.uid == post.userId;

    return Scaffold(
      appBar: AppBar(
        title: const Text("게시글 상세"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  post.nickname,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  post.text,
                  style: const TextStyle(fontSize: 16, height: 1.6),
                ),

                if (post.imageUrl != null && post.imageUrl!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      post.imageUrl!,
                      fit: BoxFit.cover,
                    ),
                  )
                ],

                const SizedBox(height: 24),
                const Divider(),

                const SizedBox(height: 12),

                // 댓글 목록
                StreamBuilder<List<Comment>>(
                  stream: _commentService.streamComments(post.id),
                  builder: (context, snap) {
                    if (snap.hasError) {
                      return Text("댓글 로드 오류: ${snap.error}");
                    }
                    if (!snap.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final comments = snap.data!;
                    if (comments.isEmpty) {
                      return const Text(
                        "아직 댓글이 없습니다.\n첫 댓글을 남겨보세요!",
                        style: TextStyle(color: Colors.grey),
                      );
                    }

                    return Column(
                      children: comments.map((c) {
                        final isMyComment = me != null && me.uid == c.userId;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    c.nickname,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF374151),
                                    ),
                                  ),
                                  if (isMyComment)
                                    PopupMenuButton<String>(
                                      onSelected: (value) {
                                        if (value == 'delete') {
                                          _deleteComment(c);
                                        }
                                      },
                                      itemBuilder: (_) => const [
                                        PopupMenuItem(
                                          value: 'delete',
                                          child: Text("삭제"),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                c.text,
                                style: const TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          ),

          // 댓글 입력창
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "댓글 입력...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _sendComment,
                  icon: const Icon(Icons.send),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
