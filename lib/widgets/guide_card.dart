import 'package:flutter/material.dart';
import '../models/guide.dart';

class GuideCard extends StatelessWidget {
  final Guide guide;
  final VoidCallback? onTap;
  const GuideCard({super.key, required this.guide, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.5,
      child: ListTile(
        onTap: onTap,
        title: Text(guide.title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(guide.summary),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
