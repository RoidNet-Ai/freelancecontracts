import 'package:material_ui/material_ui.dart';

import '../content/templates.dart';
import '../core/pdf_export.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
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

  Future<void> _edit(SavedContract item) async {
    final titleController = TextEditingController(text: item.title);
    final bodyController = TextEditingController(text: item.body);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s['editSavedTitle']),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s['savedTitleLabel']),
                const SizedBox(height: 6),
                TextField(controller: titleController),
                const SizedBox(height: 14),
                Text(s['savedBodyLabel']),
                const SizedBox(height: 6),
                TextField(
                  controller: bodyController,
                  minLines: 6,
                  maxLines: 14,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(s['cancel']),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(s['save']),
          ),
        ],
      ),
    );
    if (ok == true) {
      await widget.store.updateContract(
        SavedContract(
          id: item.id,
          templateId: item.templateId,
          title: titleController.text.trim().isEmpty
              ? item.title
              : titleController.text.trim(),
          body: bodyController.text,
          savedAt: item.savedAt,
        ),
      );
      if (mounted) setState(() {});
    }
    titleController.dispose();
    bodyController.dispose();
  }

  Future<void> _delete(SavedContract item) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s['deleteSaved']),
        content: Text(
          s['deleteSavedBody'].replaceAll('{title}', item.title),
        ),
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

  Future<void> _duplicate(SavedContract item) async {
    await widget.store.addContract(
      SavedContract(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        templateId: item.templateId,
        title: '${item.title}${s['copySuffix']}',
        body: item.body,
        savedAt: DateTime.now(),
      ),
    );
    if (!mounted) return;
    setState(() {});
    toast(context, s['duplicated']);
  }

  Future<void> _pdf(SavedContract item, {required bool share}) async {
    try {
      if (share) {
        await shareContractPdf(
          title: item.title,
          body: item.body,
          isAr: s.isAr,
          signFreelancer: s['signFreelancer'],
          signClient: s['signClient'],
        );
      } else {
        final name = await saveContractPdf(
          title: item.title,
          body: item.body,
          isAr: s.isAr,
          signFreelancer: s['signFreelancer'],
          signClient: s['signClient'],
        );
        if (!mounted) return;
        toast(context, s['pdfSaved'].replaceAll('{name}', name));
      }
    } catch (_) {
      if (!mounted) return;
      toast(context, s['pdfFailed']);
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
                const SizedBox(height: 14),
                NoteBox(s['savedExplain'], icon: Icons.info_outline),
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
                      onTap: () => _open(item),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Wrap(
                      alignment: WrapAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => _pdf(item, share: true),
                          child: Text(s['sharePdf']),
                        ),
                        TextButton(
                          onPressed: () => _pdf(item, share: false),
                          child: Text(s['savePdf']),
                        ),
                        TextButton(
                          onPressed: () => _duplicate(item),
                          child: Text(s['duplicate']),
                        ),
                        TextButton(
                          onPressed: () => _edit(item),
                          child: Text(s['edit']),
                        ),
                        TextButton(
                          onPressed: () => _delete(item),
                          child: Text(s['delete']),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
    );
  }
}
