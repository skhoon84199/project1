import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/app_state.dart';

class OrgListScreen extends StatelessWidget {
  static const routeName = '/orgs';
  const OrgListScreen({super.key});

  Future<void> _call(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openMap(String address) async {
    // 기기 기본 맵 검색(네이버/카카오/구글앱으로 연결)
    final uri =
        Uri.parse('https://www.google.com/maps/search/?api=1&query=$address');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tags =
        (ModalRoute.of(context)!.settings.arguments as List<String>?) ?? [];
    final app = context.watch<AppState>();
    final list = app.orgsByTags(tags);

    return Scaffold(
      appBar: AppBar(title: const Text('기관 안내')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: list.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) {
          final o = list[i];
          return Card(
            child: ListTile(
              title: Text(o.name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${o.address}\n전화: ${o.phone}'),
              isThreeLine: true,
              trailing: Wrap(
                spacing: 4,
                children: [
                  IconButton(
                    tooltip: '전화하기',
                    icon: const Icon(Icons.call),
                    onPressed: () => _call(o.phone),
                  ),
                  IconButton(
                    tooltip: '지도보기',
                    icon: const Icon(Icons.map_outlined),
                    onPressed: () => _openMap(o.address),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
