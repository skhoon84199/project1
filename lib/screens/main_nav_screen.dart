// lib/screens/main_nav_screen.dart
import 'package:flutter/material.dart';
import 'package:tee_step_app/screens/community/community_screen.dart';
import 'package:tee_step_app/screens/home_screen.dart';
import 'guide_category_screen.dart';
import 'policy_overview_screen.dart';
import 'roadmap_screen.dart';
import 'bookmarks_screen.dart';

class MainNavScreen extends StatefulWidget {
  const MainNavScreen({super.key});

  @override
  State<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends State<MainNavScreen> {
  int _currentIndex = 0;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final arg = ModalRoute.of(context)?.settings.arguments;
      if (arg is int && arg >= 0 && arg <= 3) {
        _currentIndex = arg;
      }
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    // 각 탭에 들어갈 화면들
    final screens = [
      const HomeScreen(), // 0: 자립가이드
      const PolicyOverviewScreen(), // 1: 정책 한 눈에
      const RoadmapScreen(), // 2: 추천 로드맵
      const CommunityScreen(), // 3: 북마크
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (idx) {
          setState(() => _currentIndex = idx);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_outlined),
            label: '정책',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.route_outlined),
            label: '로드맵',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.forum_outlined),
            label: '게시판',
          ),
        ],
      ),
    );
  }
}
