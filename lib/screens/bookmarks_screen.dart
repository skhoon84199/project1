import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../widgets/guide_card.dart';
import 'guide_detail_screen.dart';

class BookmarksScreen extends StatelessWidget {
  static const routeName = '/bookmarks';
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final list = app.bookmarkedGuides;

    return Scaffold(
      appBar: AppBar(title: const Text('북마크')),
      body: list.isEmpty
          ? const Center(child: Text('저장된 항목이 없습니다.'))
          : ListView.separated(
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
