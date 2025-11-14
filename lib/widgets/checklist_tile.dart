import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';

class ChecklistTile extends StatelessWidget {
  final String guideId;
  final int index;
  final String label;
  const ChecklistTile({
    super.key,
    required this.guideId,
    required this.index,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final done = app.isChecklistDone(guideId, index);
    return CheckboxListTile(
      title: Text(label),
      value: done,
      onChanged: (_) => app.toggleChecklist(guideId, index),
    );
  }
}
