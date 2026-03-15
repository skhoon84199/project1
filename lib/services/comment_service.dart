import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/comment.dart';

class CommentService {
  final _db = FirebaseFirestore.instance;

  /// 댓글 추가 + commentCount 증가
  Future<void> addComment({
    required String postId,
    required String text,
    required String userId,
    required String nickname,
  }) async {
    // 댓글 저장
    await _db.collection("comments").add({
      'postId': postId,
      'text': text,
      'userId': userId,
      'nickname': nickname,
      'createdAt': Timestamp.now(),
    });

    // 댓글 수 증가
    await _db.collection("posts").doc(postId).update({
      'commentCount': FieldValue.increment(1),
    });
  }

  /// 댓글 스트림
  Stream<List<Comment>> streamComments(String postId) {
    return _db
        .collection("comments")
        .where("postId", isEqualTo: postId)
        .orderBy("createdAt", descending: false)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Comment.fromDoc(d)).toList());
  }

  /// 댓글 수정
  Future<void> updateComment({
    required String commentId,
    required String text,
  }) async {
    await _db.collection("comments").doc(commentId).update({
      'text': text,
    });
  }

  /// 댓글 삭제 + commentCount 감소
  Future<void> deleteComment(String commentId, String postId) async {
    await _db.collection("comments").doc(commentId).delete();

    await _db.collection("posts").doc(postId).update({
      'commentCount': FieldValue.increment(-1),
    });
  }
}
