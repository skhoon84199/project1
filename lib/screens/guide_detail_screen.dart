import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/guide.dart';
import '../providers/app_state.dart';
import 'org_list_screen.dart';
import '../widgets/checklist_tile.dart';

class GuideDetailScreen extends StatelessWidget {
  static const routeName = '/guide-detail';
  final Guide? guide;
  const GuideDetailScreen({super.key, this.guide});

  @override
  Widget build(BuildContext context) {
    final g = guide ?? ModalRoute.of(context)!.settings.arguments as Guide;
    final app = context.watch<AppState>();
    final bookmarked = app.isBookmarked(g.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(g.title),
        actions: [
          IconButton(
            tooltip: '북마크',
            icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () => app.toggleBookmark(g.id),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(g.summary, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            const Divider(),
            Text(g.description, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 16),
            Text('체크리스트', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...List.generate(g.checklist.length, (i) {
              return ChecklistTile(
                  guideId: g.id, index: i, label: g.checklist[i]);
            }),
            const SizedBox(height: 12),
            FilledButton.icon(
              icon: const Icon(Icons.apartment),
              label: const Text('기관 안내 보기'),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  OrgListScreen.routeName,
                  arguments: g.orgTags,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
