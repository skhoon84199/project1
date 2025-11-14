import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import 'guide_list_screen.dart';
import 'bookmarks_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final cats = app.categories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('자립 가이드'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, BookmarksScreen.routeName);
            },
            icon: const Icon(Icons.bookmark),
            tooltip: '북마크',
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cats.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemBuilder: (_, i) {
          return InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                GuideListScreen.routeName,
                arguments: cats[i],
              );
            },
            child: Card(
              elevation: 1,
              child: Center(
                child: Text(
                  cats[i],
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
