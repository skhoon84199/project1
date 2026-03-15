import 'package:cloud_firestore/cloud_firestore.dart';

class Post {
  final String id;
  final String category;
  final String text;
  final String? imageUrl;
  final String userId;
  final String nickname;
  final int likeCount;
  final int commentCount;
  final Timestamp createdAt;
  final List<String> likedUsers;

  Post({
    required this.id,
    required this.category,
    required this.text,
    required this.userId,
    required this.nickname,
    required this.createdAt,
    this.imageUrl,
    this.likeCount = 0,
    this.commentCount = 0,
    this.likedUsers = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'text': text,
      'imageUrl': imageUrl,
      'userId': userId,
      'nickname': nickname,
      'likeCount': likeCount,
      'commentCount': commentCount,
      'likedUsers': likedUsers,
      'createdAt': createdAt,
    };
  }

  factory Post.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    final dynamic created = data['createdAt'];

    return Post(
      id: doc.id,
      category: data['category'] ?? '',
      text: data['text'] ?? '',
      imageUrl:
          data['imageUrl'] != null && (data['imageUrl'] as String).isNotEmpty
              ? data['imageUrl']
              : null,
      userId: data['userId'] ?? data['authorId'] ?? '',
      nickname: data['nickname'] ?? '익명',
      likeCount: data['likeCount'] ?? 0,
      commentCount: data['commentCount'] ?? 0,
      likedUsers: List<String>.from(data['likedUsers'] ?? []),
      createdAt: created is Timestamp ? created : Timestamp.now(),
    );
  }
}
