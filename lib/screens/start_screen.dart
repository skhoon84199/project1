// lib/screens/start_screen.dart
import 'package:flutter/material.dart';
import '../routes.dart';
import '../widgets/primary_button.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 배경 이미지
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.2),
                    const Color(0xFF1A3A5E).withOpacity(0.75),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          /// 메인 콘텐츠
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// 앱 이름
                  const Text(
                    'Swapp',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),

                  /// 큰 메인 메시지
                  const Text(
                    '당신의 자립을 응원합니다',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),

                  /// 감성 문구
                  const Text(
                    '혼자가 아닌 당신의 길을 위해\n스왑이 함께합니다.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 60),

                  /// 시작하기 버튼
                  PrimaryButton(
                    label: '시작하기',
                    onTap: () {
                      Navigator.of(context)
                          .pushNamed(AppRoutes.main, arguments: 0);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
