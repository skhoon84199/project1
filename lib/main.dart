import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'screens/home_screen.dart';
import 'screens/guide_list_screen.dart';
import 'screens/guide_detail_screen.dart';
import 'screens/org_list_screen.dart';
import 'screens/bookmarks_screen.dart';
import 'models/guide.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// 새로 추가한 파일들
import 'routes.dart';
import 'screens/start_screen.dart';
import 'screens/guide_category_screen.dart';
import 'screens/roadmap_screen.dart';
import 'screens/policy_overview_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState()..init(),
      child: const TeeStepApp(),
    ),
  );
}

class TeeStepApp extends StatelessWidget {
  const TeeStepApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '자립 가이드',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F7CAC)),
        useMaterial3: true,
      ),

      /// ================================
      ///   ⭐ 앱 시작 화면 지정
      /// ================================
      initialRoute: AppRoutes.start,

      /// ================================
      ///   ⭐ 라우트 테이블 통합
      /// ================================
      routes: {
        /// 새로 만든 화면들
        AppRoutes.start: (_) => const StartScreen(),
        AppRoutes.guide: (_) => const GuideCategoryScreen(),
        AppRoutes.roadmap: (_) => const RoadmapScreen(),
        AppRoutes.policies: (_) => const PolicyOverviewScreen(),

        /// 기존 기능 화면들
        '/home': (_) => const HomeScreen(),
        GuideListScreen.routeName: (_) => const GuideListScreen(),
        GuideDetailScreen.routeName: (_) => const GuideDetailScreen(),
        OrgListScreen.routeName: (_) => const OrgListScreen(),
        BookmarksScreen.routeName: (_) => const BookmarksScreen(),
      },

      /// ================================
      ///   ⭐ 상세 페이지 처리 (Guide 전달)
      /// ================================
      onGenerateRoute: (settings) {
        if (settings.name == GuideDetailScreen.routeName &&
            settings.arguments is Guide) {
          return MaterialPageRoute(
            builder: (_) =>
                GuideDetailScreen(guide: settings.arguments as Guide),
          );
        }
        return null;
      },
    );
  }
}
