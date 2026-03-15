import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/guide.dart';
import '../providers/app_state.dart';
import '../widgets/checklist_tile.dart';
import 'package:url_launcher/url_launcher.dart';

class GuideDetailScreen extends StatelessWidget {
  static const routeName = '/guide-detail';
  final Guide? guide;
  const GuideDetailScreen({super.key, this.guide});

  /// 🔥 카카오맵으로 기관 검색 열기
  Future<void> _openOrgMap(BuildContext context, Guide g) async {
    // 카테고리 → 기관 이름 매핑
    final Map<String, String> categoryToOrgName = {
      '주거': '서울주거복지센터',
      '일자리': '서울고용센터',
      '지원금': '복지로 종합복지센터',
      '생활·금융': '서민금융통합지원센터',
      '법률': '대한법률구조공단 서울중앙지부',
    };

    // 매핑된 기관명 또는 정책 제목으로 검색
    final query = categoryToOrgName[g.category] ?? g.title;
    final encoded = Uri.encodeComponent(query);

    // 카카오맵 검색 URL
    final uri = Uri.parse('https://map.kakao.com/link/search/$encoded');

    // 외부 브라우저 또는 카카오맵 앱 열기
    final success = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('지도를 열 수 없습니다. 잠시 후 다시 시도해 주세요.')),
      );
    }
  }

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
            icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_outline),
            onPressed: () => app.toggleBookmark(g.id),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            /// 요약
            Text(g.summary, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),

            const Divider(),

            /// 상세내용
            Text(g.description, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 20),

            /// 체크리스트
            Text("체크리스트", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...List.generate(
              g.checklist.length,
              (i) => ChecklistTile(
                guideId: g.id,
                index: i,
                label: g.checklist[i],
              ),
            ),

            const SizedBox(height: 20),

            /// 기관 안내 보기 (카카오맵 연결)
            FilledButton.icon(
              icon: const Icon(Icons.map_outlined),
              label: const Text("기관 안내 보기"),
              onPressed: () => _openOrgMap(context, g),
            ),
          ],
        ),
      ),
    );
  }
}
