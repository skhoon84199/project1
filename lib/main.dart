import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tee_step_app/models/post.dart';
import 'package:tee_step_app/screens/community/post_detail_screen.dart';
import 'providers/app_state.dart';
import 'screens/home_screen.dart';
import 'screens/guide_list_screen.dart';
import 'screens/guide_detail_screen.dart';
import 'screens/org_list_screen.dart';
import 'screens/bookmarks_screen.dart';
import 'models/guide.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'screens/community/write_post_screen.dart';
import 'screens/community/community_screen.dart';
import 'routes.dart';
import 'screens/start_screen.dart';
import 'screens/guide_category_screen.dart';
import 'screens/roadmap_screen.dart';
import 'screens/policy_overview_screen.dart';
import 'screens/main_nav_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // await FirebaseAuth.instance.signInAnonymously();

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

      // 앱 시작 화면: 인트로(배경 이미지)
      initialRoute: AppRoutes.start,

      routes: {
        // 인트로
        AppRoutes.start: (_) => const StartScreen(),

        // 하단탭이 있는 메인 화면
        AppRoutes.main: (_) => const MainNavScreen(),

        AppRoutes.guide: (_) => const GuideCategoryScreen(),
        AppRoutes.roadmap: (_) => const RoadmapScreen(),
        AppRoutes.policies: (_) => const PolicyOverviewScreen(),

        '/home': (_) => const HomeScreen(),
        GuideListScreen.routeName: (_) => const GuideListScreen(),
        GuideDetailScreen.routeName: (_) => const GuideDetailScreen(),
        OrgListScreen.routeName: (_) => const OrgListScreen(),
        BookmarksScreen.routeName: (_) => const BookmarksScreen(),

        '/write-post': (_) => const WritePostScreen(),
      },

      // GuideDetail에 Guide 객체 넘길 때 처리
      onGenerateRoute: (settings) {
        if (settings.name == '/post-detail' && settings.arguments is Post) {
          final post = settings.arguments as Post;
          return MaterialPageRoute(
            builder: (_) => PostDetailScreen(post: post),
          );
        }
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
