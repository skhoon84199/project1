import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/guide.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final guides = app.guides;

    // 인기 정책 랜덤 8개
    final random = [...guides]..shuffle(Random());
    final popular = random.take(8).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("홈"),
        centerTitle: true,

        // 오른쪽 상단 북마크 버튼 추가
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_outline),
            tooltip: "북마크",
            onPressed: () {
              Navigator.pushNamed(context, '/bookmarks');
            },
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildWarmMessage(context),
          const SizedBox(height: 24),
          Text("🔥 인기 정책", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ...popular.map((g) => _policyCard(context, g)),
        ],
      ),
    );
  }
}

//  정책 카드 UI

Widget _policyCard(BuildContext context, Guide g) {
  final app = Provider.of<AppState>(context);
  final bookmarked = app.isBookmarked(g.id);

  return Card(
    elevation: 1,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      title: Text(
        g.title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        g.summary,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: () {
        Navigator.pushNamed(context, '/guide-detail', arguments: g);
      },
    ),
  );
}

//  감정 메시지 카드

Widget _buildWarmMessage(BuildContext context) {
  const shortText =
      "새로운 시작은 두렵고 벅찰 수 있어요.\n하지만 여기까지 온 것만으로도 정말 대단한 걸음이에요.\n천천히, 당신의 속도로 나아가도 괜찮습니다.";

  const fullText = "새로운 시작을 맞이하면서 두렵고 벅찰 수 있지만, 그 감정은 자연스러운 것입니다.\n"
      "그동안 스스로 버텨온 시간과 노력들은 결코 가벼운 것이 아니며, 지금 이 자리에 있는 것만으로도 이미 큰 걸음을 내딛으신 것입니다.\n\n"
      "앞으로 길이 익숙하지 않거나 막막하게 느껴질 때도 괜찮아요. "
      "도움이 필요하다면 요청해도 되고, 잠시 쉬어가도 괜찮습니다. "
      "당신은 혼자가 아니며, 당신을 응원하는 사람들이 분명히 있습니다.\n\n"
      "실수해도 괜찮고 멈춰도 괜찮습니다. 그것 또한 당신의 여정의 일부이며 "
      "미래를 향한 중요한 과정입니다.\n\n"
      "당신 앞에는 아직 펼쳐지지 않은 수많은 가능성들이 있습니다.\n"
      "스스로를 믿고 천천히 나아가주세요.";

  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.blue.shade50,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "✨ 오늘도 잘 오셨어요.",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(shortText, style: TextStyle(fontSize: 14, height: 1.5)),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (_) => Padding(
                padding: const EdgeInsets.all(20),
                child: const Text(
                  fullText,
                  style: TextStyle(fontSize: 15, height: 1.6),
                ),
              ),
            );
          },
          child: const Text("전체 메시지 보기 →"),
        )
      ],
    ),
  );
}
