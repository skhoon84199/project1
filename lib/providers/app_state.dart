import 'dart:math';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/guide.dart';
import '../models/org.dart';
import '../services/firestore_service.dart';
import '../models/app_user.dart';

class AppState extends ChangeNotifier {
  final _fs = FirestoreService();

  List<Guide> _guides = [];
  List<Org> _orgs = [];

  List<Guide> get guides => _guides;
  List<Org> get orgs => _orgs;

  Set<String> _bookmarks = {};
  Map<String, Set<int>> _checklistDone = {};

  AppUser? currentUser;

  List<String> get categories => const [
        '주거',
        '일자리',
        '지원금',
        '생활·금융',
        '법률',
      ];

  //   초기화
  Future<void> init() async {
    final auth = FirebaseAuth.instance;

    // 1) 익명 로그인 보장
    if (auth.currentUser == null) {
      await auth.signInAnonymously();
    }

    final sp = await SharedPreferences.getInstance();

    // 2) 저장된 닉네임 확인
    String? savedNickname = sp.getString("nickname");

    // 3) 없으면 새 랜덤 닉네임 생성
    savedNickname ??= _generateRandomNickname();
    await sp.setString("nickname", savedNickname);

    // 4) 사용자 정보 저장
    currentUser = AppUser(
      uid: auth.currentUser!.uid,
      nickname: savedNickname,
    );

    // 5) 로컬 데이터(북마크/체크리스트) 로드
    await _loadLocal();

    // 6) Firestore 정책/기관 데이터 로드
    await _loadData();

    notifyListeners();
  }

  //   랜덤 닉네임 생성 함수
  String _generateRandomNickname() {
    const adjectives = [
      "따뜻한",
      "용감한",
      "행복한",
      "빛나는",
      "든든한",
      "귀여운",
      "차분한",
      "신나는",
      "기쁜",
      "부지런한",
      "평온한",
      "열정적인",
    ];

    const nouns = [
      "바람",
      "햇살",
      "별",
      "고래",
      "나무",
      "강아지",
      "고양이",
      "산새",
      "파랑새",
      "구름",
      "달빛",
      "호수",
    ];

    final rand = Random();
    final adj = adjectives[rand.nextInt(adjectives.length)];
    final noun = nouns[rand.nextInt(nouns.length)];
    final num = rand.nextInt(900) + 100; // 100~999

    return "$adj$noun$num"; // 예: 따뜻한고래421
  }

  //   Firestore 데이터 로드
  Future<void> _loadData() async {
    _guides = await _fs.fetchGuides();
    _orgs = await _fs.fetchOrgs();
    notifyListeners();
  }

  //   Guides
  List<Guide> guidesByCategory(String category) =>
      _guides.where((g) => g.category == category).toList();

  //   Orgs
  List<Org> orgsByTags(List<String> tags) =>
      _orgs.where((o) => o.tags.any((t) => tags.contains(t))).toList();

  //   Local – SharedPreferences (북마크 + 체크리스트)
  Future<void> _loadLocal() async {
    final sp = await SharedPreferences.getInstance();

    // 북마크 불러오기
    _bookmarks = sp.getStringList("bookmarks")?.toSet() ?? {};

    // 체크리스트 불러오기
    final m = <String, Set<int>>{};
    for (final key in sp.getKeys()) {
      if (key.startsWith("cl_")) {
        final gid = key.substring(3);
        final list = sp.getStringList(key) ?? [];
        m[gid] = list.map(int.parse).toSet();
      }
    }
    _checklistDone = m;

    notifyListeners();
  }

  Future<void> _saveLocal() async {
    final sp = await SharedPreferences.getInstance();

    // 북마크 저장
    await sp.setStringList("bookmarks", _bookmarks.toList());

    // 체크리스트 저장
    for (final gid in _checklistDone.keys) {
      await sp.setStringList(
        "cl_$gid",
        _checklistDone[gid]!.map((e) => e.toString()).toList(),
      );
    }
  }

  //   북마크
  bool isBookmarked(String id) => _bookmarks.contains(id);

  void toggleBookmark(String id) {
    if (_bookmarks.contains(id)) {
      _bookmarks.remove(id);
    } else {
      _bookmarks.add(id);
    }
    _saveLocal();
    notifyListeners();
  }

  List<Guide> get bookmarkedGuides =>
      _guides.where((g) => _bookmarks.contains(g.id)).toList();

  //   Checklist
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
