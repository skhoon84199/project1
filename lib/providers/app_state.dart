import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/guide.dart';
import '../models/org.dart';
import '../services/firestore_service.dart';

class AppState extends ChangeNotifier {
  final _fs = FirestoreService();

  List<Guide> _guides = [];
  List<Org> _orgs = [];

  Set<String> _bookmarks = {};
  Map<String, Set<int>> _checklistDone = {};

  List<String> get categories => const [
        '주거',
        '일자리',
        '지원금',
        '생활·금융',
        '법률',
      ];

  Future<void> init() async {
    await _loadData();
    await _loadLocal();
  }

  Future<void> _loadData() async {
    _guides = await _fs.fetchGuides();
    _orgs = await _fs.fetchOrgs();
    notifyListeners();
  }

  // ===========================
  //   Guides
  // ===========================
  List<Guide> guidesByCategory(String category) =>
      _guides.where((g) => g.category == category).toList();

  // ===========================
  //   Orgs
  // ===========================
  List<Org> orgsByTags(List<String> tags) =>
      _orgs.where((o) => o.tags.any((t) => tags.contains(t))).toList();

  // ===========================
  //   Local – SharedPreferences
  // ===========================
  Future<void> _loadLocal() async {
    final sp = await SharedPreferences.getInstance();

    _bookmarks = sp.getStringList("bookmarks")?.toSet() ?? {};

    final m = <String, Set<int>>{};
    sp.getKeys().forEach((k) {
      if (k.startsWith("cl_")) {
        final gid = k.substring(3);
        final list = sp.getStringList(k) ?? [];
        m[gid] = list.map(int.parse).toSet();
      }
    });
    _checklistDone = m;
    notifyListeners();
  }

  Future<void> _saveLocal() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setStringList("bookmarks", _bookmarks.toList());
    for (final gid in _checklistDone.keys) {
      await sp.setStringList(
        "cl_$gid",
        _checklistDone[gid]!.map((e) => e.toString()).toList(),
      );
    }
  }

  // bookmarks
  bool isBookmarked(String id) => _bookmarks.contains(id);
  void toggleBookmark(String id) {
    if (isBookmarked(id)) {
      _bookmarks.remove(id);
    } else {
      _bookmarks.add(id);
    }
    _saveLocal();
    notifyListeners();
  }

  List<Guide> get bookmarkedGuides =>
      _guides.where((g) => _bookmarks.contains(g.id)).toList();

  // checklist
  bool isChecklistDone(String gid, int index) =>
      _checklistDone[gid]?.contains(index) ?? false;

  void toggleChecklist(String gid, int index) {
    _checklistDone.putIfAbsent(gid, () => {});
    if (_checklistDone[gid]!.contains(index)) {
      _checklistDone[gid]!.remove(index);
    } else {
      _checklistDone[gid]!.add(index);
    }
    _saveLocal();
    notifyListeners();
  }
}
