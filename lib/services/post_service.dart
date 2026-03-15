import 'dart:io';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/app_user.dart';
import '../models/post.dart';

class PostService {
  final _db = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;

  /// 게시글 생성
  Future<void> createPost({
    required String category,
    required String text,
    required AppUser user,
    File? imageFile,
    Uint8List? webImage,
    String? webFileName,
  }) async {
    String imageUrl = "";

    if (imageFile != null) {
      final fileName = "posts/${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref = _storage.ref().child(fileName);
      await ref.putFile(imageFile);
      imageUrl = await ref.getDownloadURL();
    }

    if (webImage != null && webFileName != null) {
      final ref = _storage.ref().child("posts/$webFileName");
      await ref.putData(webImage);
      imageUrl = await ref.getDownloadURL();
    }

    await _db.collection("posts").add({
      "category": category,
      "text": text,
      "userId": user.uid,
      "nickname": user.nickname,
      "imageUrl": imageUrl,
      "likeCount": 0,
      "commentCount": 0,
      "likedUsers": [],
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  /// 스트림
  Stream<List<Post>> streamPostsByCategory(String category) {
    return _db
        .collection("posts")
        .where("category", isEqualTo: category)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Post.fromDoc(d)).toList());
  }

  /// 수정
  Future<void> updatePost({
    required String postId,
    required String text,
  }) async {
    await _db.collection("posts").doc(postId).update({
      "text": text,
      "updatedAt": FieldValue.serverTimestamp(),
    });
  }

  /// 삭제
  Future<void> deletePost(String postId) async {
    await _db.collection("posts").doc(postId).delete();
  }

  /// 좋아요 토글
  Future<void> toggleLike({
    required String postId,
    required String userId,
  }) async {
    final ref = _db.collection("posts").doc(postId);
    final snap = await ref.get();

    final data = snap.data()!;
    final List likedUsers = List.from(data['likedUsers'] ?? []);

    if (likedUsers.contains(userId)) {
      likedUsers.remove(userId);
    } else {
      likedUsers.add(userId);
    }

    await ref.update({
      "likedUsers": likedUsers,
      "likeCount": likedUsers.length,
    });
  }
}
