import 'package:flutter/material.dart';
import '../routes.dart';
import '../widgets/primary_button.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 배경 이미지 (assets에 추가해서 pubspec.yaml에 등록해야 함)
          Image.asset(
            'assets/images/firstpic.jpg',
            fit: BoxFit.cover,
          ),
          // 반투명 오버레이
          Container(
            color: Colors.black.withOpacity(0.25),
          ),
          // 버튼들
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Spacer(),
                  // 로고/앱 이름 대신 간단한 문구
                  const Text(
                    '스왑 Swapp',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '보호종료청년의 자립을\n함께 준비하는 앱',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: size.height * 0.25),
                  PrimaryButton(
                    label: '추천 로드맵',
                    onTap: () {
                      Navigator.of(context).pushNamed(AppRoutes.roadmap);
                    },
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: '정책 한 눈에 보기',
                    onTap: () {
                      Navigator.of(context).pushNamed(AppRoutes.policies);
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
