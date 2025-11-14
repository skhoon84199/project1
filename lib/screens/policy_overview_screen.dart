import 'package:flutter/material.dart';
import '../routes.dart';
import '../widgets/primary_button.dart';
import 'guide_category_screen.dart';

class PolicyOverviewScreen extends StatelessWidget {
  const PolicyOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('정책 한 눈에 보기'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '보호종료청년에게 필요한 정책과 지원금을\n한 곳에서 모아서 보여주는 화면입니다.\n\n지금은 예시 화면이고, 나중에\nFirestore와 연동해서 실제 데이터를 보여주면 됩니다.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: '자립가이드로 보기',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const GuideCategoryScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
