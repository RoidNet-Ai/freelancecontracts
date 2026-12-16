import 'package:material_ui/material_ui.dart';

import '../content/templates.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets/art.dart';
import 'preview_page.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({super.key, required this.store});

  final Store store;

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  ContractTemplate _template(String id) =>
      templates.firstWhere((t) => t.id == id, orElse: () => templates.first);

  Future<void> _delete(SavedContract item) async {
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
  }

  void _open(SavedContract item) {
    final template = _template(item.templateId);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PreviewPage(
          template: template,
          body: item.body,
          store: widget.store,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final saved = widget.store.saved;
    return Scaffold(
      appBar: AppBar(title: Text(s['homeSaved'])),
      body: saved.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 48),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SceneArt(Scene.saved, height: 220),
                    const SizedBox(height: 20),
                    Text(
                      s['savedEmpty'],
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF6B6255),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 26),
              children: [
                const SceneArt(Scene.saved, height: 148),
                const SizedBox(height: 18),
                for (final item in saved) ...[
                  Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: DocCover(
                        motif: motifForTemplate(item.templateId),
                        groupId: _template(item.templateId).groupId,
                        width: 40,
                        height: 52,
                      ),
                      title: Text(
                        item.title,
                        style: theme.textTheme.titleMedium,
                      ),
                      subtitle: Text(
                        '${s['savedAt']} ${item.savedAt.year}-'
                        '${item.savedAt.month.toString().padLeft(2, '0')}-'
                        '${item.savedAt.day.toString().padLeft(2, '0')}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, size: 20),
                        onPressed: () => _delete(item),
                      ),
                      onTap: () => _open(item),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
    );
  }
}
