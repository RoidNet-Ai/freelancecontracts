import 'package:material_ui/material_ui.dart';

import '../content/checklists.dart';
import '../core/app_config.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../widgets.dart';
import '../widgets/art.dart';

class ChecklistPage extends StatefulWidget {
  const ChecklistPage({super.key, required this.store});

  final Store store;

  @override
  State<ChecklistPage> createState() => _ChecklistPageState();
}

class _ChecklistPageState extends State<ChecklistPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final done = widget.store.checked;
    final total = checklist.length;
    final doneCount = checklist.where((c) => done.contains(c.id)).length;
    return Scaffold(
      appBar: AppBar(title: Text(s['homeChecklist'])),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        children: [
          HeroBanner(
            scene: Scene.checklist,
            title: s['homeChecklist'],
            line: s['heroChecklist'],
            tint: tintFor('relation'),
          ),
          const SizedBox(height: 16),
          Text(
            s['checklistIntro'],
            style: theme.textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF4A443A),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: total == 0 ? 0 : doneCount / total,
                    minHeight: 8,
                    backgroundColor: const Color(0xFFE7DECF),
                    valueColor: const AlwaysStoppedAnimation(AppConfig.accent),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '$doneCount/$total',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppConfig.seed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          for (final item in checklist)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: CheckboxListTile(
                value: done.contains(item.id),
                onChanged: (_) async {
                  await widget.store.toggleChecked(item.id);
                  if (mounted) setState(() {});
                },
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  item.text(isAr),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.5,
                    decoration: done.contains(item.id)
                        ? TextDecoration.lineThrough
                        : null,
                    color: done.contains(item.id)
                        ? const Color(0xFF9A9082)
                        : const Color(0xFF2B2A26),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 10),
          NoteBox(s.disclaimerText),
        ],
      ),
    );
  }
}
