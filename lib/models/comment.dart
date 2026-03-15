import 'package:cloud_firestore/cloud_firestore.dart';

class Comment {
  final String id;
  final String text;
  final String userId;
  final String nickname;
  final Timestamp createdAt;

  Comment({
    required this.id,
    required this.text,
    required this.userId,
    required this.nickname,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'userId': userId,
      'nickname': nickname,
      'createdAt': createdAt,
    };
  }

  factory Comment.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Comment(
      id: doc.id,
      text: data['text'] ?? '',
      userId: data['userId'] ?? '',
      nickname: data['nickname'] ?? '',
      createdAt: data['createdAt'] ?? Timestamp.now(),
    );
  }
}
