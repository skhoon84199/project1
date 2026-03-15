import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_user.dart';
import '../utils/nickname_generator.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  Future<AppUser> initUser() async {
    final user = _auth.currentUser!;
    final ref = _db.collection("users").doc(user.uid);

    final snap = await ref.get();

    if (!snap.exists) {
      final newUser = AppUser(
        uid: user.uid,
        nickname: generateNickname(),
      );

      await ref.set(newUser.toMap());
      return newUser;
    }

    return AppUser.fromMap(snap.data()!);
  }
}
