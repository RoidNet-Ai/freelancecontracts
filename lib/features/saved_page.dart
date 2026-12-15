import 'package:material_ui/material_ui.dart';

import '../content/templates.dart';
import '../core/store.dart';
import '../core/strings.dart';
import 'preview_page.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({super.key, required this.store});

  final Store store;

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final saved = widget.store.saved;
    return Scaffold(
      appBar: AppBar(title: Text(s['homeSaved'])),
      body: saved.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  s['savedEmpty'],
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF6B6255),
                  ),
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 26),
              itemCount: saved.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final item = saved[i];
                final date =
                    '${item.savedAt.year}-${item.savedAt.month.toString().padLeft(2, '0')}-${item.savedAt.day.toString().padLeft(2, '0')}';
                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    title: Text(item.title, style: theme.textTheme.titleMedium),
                    subtitle: Text('${s['savedAt']} $date'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20),
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(s['deleteSaved']),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: Text(s['cancel']),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: Text(s['delete']),
                              ),
                            ],
                          ),
                        );
                        if (ok == true) {
                          await widget.store.removeContract(item.id);
                          if (mounted) setState(() {});
                        }
                      },
                    ),
                    onTap: () {
                      final template = templates.firstWhere(
                        (t) => t.id == item.templateId,
                        orElse: () => templates.first,
                      );
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => PreviewPage(
                            template: template,
                            body: item.body,
                            store: widget.store,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
