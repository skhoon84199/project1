import 'package:flutter/material.dart';
import '../community/post_list_screen.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  final List<Map<String, String>> categories = const [
    {"id": "life", "label": "일상/고민"},
    {"id": "housing", "label": "주거"},
    {"id": "job", "label": "취업/교육"},
    {"id": "support", "label": "지원금"},
    {"id": "free", "label": "자유"},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            "게시판",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: TabBar(
            isScrollable: true,
            labelColor: Colors.black,
            indicatorColor: Colors.black87,
            tabs: categories.map((c) => Tab(text: c["label"])).toList(),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit),
              tooltip: "글쓰기",
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/write-post',
                );
              },
            )
          ],
        ),
        body: TabBarView(
          children: categories
              .map((c) => PostListScreen(category: c["id"]!))
              .toList(),
        ),
      ),
    );
  }
}
