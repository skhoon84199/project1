import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';

class GuideCategoryScreen extends StatelessWidget {
  const GuideCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('자립가이드'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            const Text(
              '"혼자가 아닙니다. 언제나 함께합니다."',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              label: '주거',
              onTap: () {
                // TODO: 주거 가이드 화면으로 이동
              },
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: '일자리',
              onTap: () {
                // TODO: 일자리 가이드 화면으로 이동
              },
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: '생활 금융',
              onTap: () {
                // TODO: 생활 금융 가이드 화면으로 이동
              },
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: '법률',
              onTap: () {
                // TODO: 법률 가이드 화면으로 이동
              },
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: '지원금',
              onTap: () {
                // TODO: 지원금 가이드 화면으로 이동
              },
            ),
          ],
        ),
      ),
    );
  }
}
