import 'package:material_ui/material_ui.dart';

import '../contract_engine.dart';
import '../core/app_config.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'builder_page.dart';
import 'paywall_page.dart';

/// Section headings pulled out of the contract body, so the page can say what
/// the document covers before anyone reads it.
List<String> sectionsOf(String body) {
  final out = <String>[];
  for (final line in body.split('\n')) {
    final match = RegExp(r'^(\d+)\.\s+(.+)$').firstMatch(line.trim());
    if (match != null) out.add('${match.group(1)}. ${match.group(2)}');
  }
  return out;
}

class TemplatePage extends StatefulWidget {
  const TemplatePage({
    super.key,
    required this.template,
    required this.store,
    required this.locked,
  });

  final ContractTemplate template;
  final Store store;
  final bool locked;

  @override
  State<TemplatePage> createState() => _TemplatePageState();
}

class _TemplatePageState extends State<TemplatePage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final template = widget.template;
    final body = template.body(isAr);
    final sections = sectionsOf(body);
    return Scaffold(
      appBar: AppBar(
        title: Text(template.title(isAr)),
        actions: [
          IconButton(
            onPressed: () async {
              await widget.store.toggleFavorite(template.id);
              if (mounted) setState(() {});
            },
            icon: Icon(
              widget.store.isFavorite(template.id)
                  ? Icons.bookmark
                  : Icons.bookmark_border,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: tintFor(template.groupId).soft,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                DocCover(
                  motif: motifForTemplate(template.id),
                  groupId: template.groupId,
                  width: 96,
                  height: 124,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    template.summary(isAr),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Pal.navy,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _Meta(
                icon: Icons.subject,
                label: '${wordCount(body)} ${s['words']}',
              ),
              const SizedBox(width: 10),
              _Meta(icon: Icons.list_alt, label: '${sections.length}'),
              const SizedBox(width: 10),
              _Meta(
                icon: Icons.edit_note,
                label: '${template.placeholders.length}',
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (widget.locked)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE6DDCE)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const ProTag(),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          s['lockedTitle'],
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s['lockedBody'],
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF6B6255),
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: () => showPaywall(context, widget.store),
                    child: Text(s['unlock']),
                  ),
                ],
              ),
            ),
          if (sections.isNotEmpty) ...[
            SectionTitle(s['clausesIncluded']),
            for (final section in sections)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 6, right: 8),
                      child: Icon(
                        Icons.circle,
                        size: 6,
                        color: AppConfig.accent,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        section,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF3C3730),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 18),
          if (!widget.locked) ...[
            FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BuilderPage(
                    template: template,
                    store: widget.store,
                  ),
                ),
              ),
              icon: const Icon(Icons.edit_document, size: 20),
              label: Text(s['useTemplate']),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => _BlankBodyPage(template: template),
                ),
              ),
              child: Text(s['rawTemplate']),
            ),
          ],
          const SizedBox(height: 18),
          NoteBox(s.disclaimerText),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF1EAE0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: const Color(0xFF7A6F5F)),
          const SizedBox(width: 5),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: const Color(0xFF5F574A),
                ),
          ),
        ],
      ),
    );
  }
}

class _BlankBodyPage extends StatelessWidget {
  const _BlankBodyPage({required this.template});

  final ContractTemplate template;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(s['rawTemplate'])),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          NoteBox(s['placeholdersNote'], icon: Icons.info_outline),
          const SizedBox(height: 14),
          SelectableText(
            template.body(s.isAr),
            style: theme.textTheme.bodyMedium?.copyWith(
              height: 1.7,
              color: const Color(0xFF2B2A26),
            ),
          ),
        ],
      ),
    );
  }
}
