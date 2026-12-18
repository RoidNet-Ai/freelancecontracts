import 'package:material_ui/material_ui.dart';

import '../content/clauses.dart';
import '../content/letters.dart';
import '../content/templates.dart';
import '../core/access.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'clause_flow.dart';
import 'letters_tab.dart';
import 'template_page.dart';

/// Everything the user marked with the bookmark, in one list. Each row
/// opens the item and has a clear Remove text button.
class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key, required this.store});

  final Store store;

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final ids = widget.store.favorites;
    final favTemplates = templates.where((t) => ids.contains(t.id)).toList();
    final favClauses = clauses.where((c) => ids.contains(c.id)).toList();
    final favLetters = letters.where((l) => ids.contains(l.id)).toList();
    final empty = favTemplates.isEmpty && favClauses.isEmpty && favLetters.isEmpty;
    return Scaffold(
      appBar: AppBar(title: Text(s['favorites'])),
      body: empty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Text(
                  s['favoritesEmpty'],
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 26),
              children: [
                NoteBox(s['favoritesExplain'], icon: Icons.bookmark_border),
                const SizedBox(height: 16),
                for (final t in favTemplates) ...[
                  ContentTile(
                    cover: DocCover(motif: motifForTemplate(t.id), groupId: t.groupId),
                    title: t.title(isAr),
                    subtitle: t.summary(isAr),
                    locked: Access.templateLocked(widget.store, t.id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => TemplatePage(
                          template: t,
                          store: widget.store,
                          locked: Access.templateLocked(widget.store, t.id),
                        ),
                      ),
                    ),
                  ),
                  _RemoveRow(onRemove: () => _remove(t.id)),
                ],
                for (final c in favClauses) ...[
                  ContentTile(
                    cover: DocCover(motif: motifForGroup(c.groupId), groupId: c.groupId, width: 64, height: 82),
                    title: c.title(isAr),
                    subtitle: c.plain(isAr),
                    locked: Access.clauseLocked(widget.store, c.id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ClauseFlow(clause: c, store: widget.store),
                      ),
                    ),
                  ),
                  _RemoveRow(onRemove: () => _remove(c.id)),
                ],
                for (final l in favLetters) ...[
                  ContentTile(
                    cover: DocCover(motif: motifForGroup(l.groupId), groupId: l.groupId, width: 64, height: 82),
                    title: l.title(isAr),
                    subtitle: l.when(isAr),
                    locked: Access.letterLocked(widget.store, l.id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => LetterPage(
                          letter: l,
                          store: widget.store,
                          locked: Access.letterLocked(widget.store, l.id),
                        ),
                      ),
                    ),
                  ),
                  _RemoveRow(onRemove: () => _remove(l.id)),
                ],
              ],
            ),
    );
  }

  Future<void> _remove(String id) async {
    await widget.store.toggleFavorite(id);
    if (mounted) setState(() {});
  }
}

class _RemoveRow extends StatelessWidget {
  const _RemoveRow({required this.onRemove});

  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 2, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(onPressed: onRemove, child: Text(s['removeFavorite'])),
        ],
      ),
    );
  }
}
