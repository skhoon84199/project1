import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/guide.dart';
import 'bookmarks_screen.dart';

class PolicyOverviewScreen extends StatefulWidget {
  const PolicyOverviewScreen({super.key});

  @override
  State<PolicyOverviewScreen> createState() => _PolicyOverviewScreenState();
}

class _PolicyOverviewScreenState extends State<PolicyOverviewScreen> {
  String _searchQuery = '';
  String _selectedCategory = '전체';

  final List<String> _categories = [
    '전체',
    '주거',
    '일자리',
    '생활·금융',
    '법률',
    '지원금',
  ];

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    List<Guide> list = app.guides;

    // 검색 필터
    if (_searchQuery.isNotEmpty) {
      list = list
          .where((g) =>
              g.title.contains(_searchQuery) ||
              g.summary.contains(_searchQuery) ||
              g.description.contains(_searchQuery))
          .toList();
    }

    // 카테고리 필터
    if (_selectedCategory != '전체') {
      list = list.where((g) => g.category == _selectedCategory).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('정책 한 눈에 보기'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_outline),
            tooltip: '북마크',
            onPressed: () {
              Navigator.pushNamed(context, BookmarksScreen.routeName);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // 검색창
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: '정책 검색',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() => _searchQuery = value.trim());
              },
            ),
          ),

          // 카테고리 필터
          SizedBox(
            height: 45,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final c = _categories[i];
                final selected = _selectedCategory == c;

                return ChoiceChip(
                  label: Text(c),
                  selected: selected,
                  selectedColor: Colors.blue.shade200,
                  onSelected: (_) {
                    setState(() => _selectedCategory = c);
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // 정책 리스트
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text("해당 조건에 맞는 정책이 없습니다."))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final g = list[i];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 1,
                        child: ListTile(
                          title: Text(
                            g.title,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            g.summary,
                            style: const TextStyle(fontSize: 14, height: 1.4),
                          ),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/guide-detail',
                              arguments: g,
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
