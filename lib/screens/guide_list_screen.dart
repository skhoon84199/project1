import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../widgets/guide_card.dart';
import 'guide_detail_screen.dart';

class GuideListScreen extends StatelessWidget {
  static const routeName = '/guides';
  const GuideListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final category = ModalRoute.of(context)!.settings.arguments as String?;
    final app = context.watch<AppState>();
    final list = category == null ? [] : app.guidesByCategory(category);

    return Scaffold(
      appBar: AppBar(title: Text(category ?? '목록')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: list.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) {
          final g = list[i];
          return GuideCard(
            guide: g,
            onTap: () {
              Navigator.pushNamed(
                context,
                GuideDetailScreen.routeName,
                arguments: g,
              );
            },
          );
        },
      ),
    );
  }
}
