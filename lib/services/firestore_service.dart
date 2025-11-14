import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/guide.dart';
import '../models/org.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  Future<List<Guide>> fetchGuides() async {
    final snap = await _db.collection("guides").get();
    return snap.docs.map((d) => Guide.fromMap(d.id, d.data())).toList();
  }

  Future<List<Org>> fetchOrgs() async {
    final snap = await _db.collection("orgs").get();
    return snap.docs.map((d) => Org.fromMap(d.id, d.data())).toList();
  }
}
