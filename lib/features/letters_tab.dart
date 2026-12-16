import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../content/groups.dart';
import '../content/letter_fill.dart';
import '../content/letters.dart';
import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'paywall_page.dart';

class LettersTab extends StatefulWidget {
  const LettersTab({super.key, required this.store});

  final Store store;

  @override
  State<LettersTab> createState() => _LettersTabState();
}

class _LettersTabState extends State<LettersTab> {
  String _group = 'all';

  @override
  Widget build(BuildContext context) {
    final isAr = s.isAr;
    final visible = letters
        .where((l) => _group == 'all' || l.groupId == _group)
        .toList();
    final groups = [
      ('all', s['all']),
      for (final g in letterGroups) (g.id, g.name(isAr)),
    ];
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ValueListenableBuilder<bool>(
          valueListenable: Billing.isPro,
          builder: (context, pro, _) {
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeroBanner(
                          scene: Scene.letters,
                          title: s.appName,
                          line: s['heroLettersCount'].replaceAll(
                            '{n}',
                            '${letters.length}',
                          ),
                          tint: tintFor('relation2'),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: GroupFilter(
                    groups: groups,
                    selected: _group,
                    onSelected: (id) => setState(() => _group = id),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 26),
                  sliver: SliverList.separated(
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final letter = visible[i];
                      final index = letters.indexOf(letter);
                      final locked = !pro && index >= Billing.freeLetterCount;
                      final inGroup = letters
                          .where((x) => x.groupId == letter.groupId)
                          .toList()
                          .indexOf(letter);
                      return ContentTile(
                        cover: DocCover(
                          motif: motifForGroup(letter.groupId, inGroup),
                          groupId: letter.groupId,
                          width: 64,
                          height: 82,
                        ),
                        title: letter.title(isAr),
                        subtitle: letter.when(isAr),
                        locked: locked,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => LetterPage(
                              letter: letter,
                              store: widget.store,
                              locked: locked,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class LetterPage extends StatelessWidget {
  const LetterPage({
    super.key,
    required this.letter,
    required this.store,
    required this.locked,
  });

  final Letter letter;
  final Store store;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return Scaffold(
      appBar: AppBar(
        title: Text(groupName(letterGroups, letter.groupId, isAr)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(letter.title(isAr), style: theme.textTheme.displaySmall),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF3ECE1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.schedule, size: 18, color: Color(0xFF8A7B63)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    letter.when(isAr),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF5F574A),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (locked)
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
                  const ProTag(),
                  const SizedBox(height: 10),
                  Text(s['lockedBody'], style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: () => showPaywall(context, store),
                    child: Text(s['unlock']),
                  ),
                ],
              ),
            )
          else ...[
            Text(
              s['subject'],
              style: theme.textTheme.labelLarge?.copyWith(
                color: AppConfig.seed,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE6DDCE)),
              ),
              child: SelectableText(
                letterText(letter.subject(isAr), isAr),
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              s['body'],
              style: theme.textTheme.labelLarge?.copyWith(
                color: AppConfig.seed,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE6DDCE)),
              ),
              child: SelectableText(
                letterText(letter.body(isAr), isAr),
                style: theme.textTheme.bodyMedium?.copyWith(
                  height: 1.7,
                  color: const Color(0xFF23221F),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await Clipboard.setData(
                        ClipboardData(
                          text:
                              '${letterText(letter.subject(isAr), isAr)}\n\n${letterText(letter.body(isAr), isAr)}',
                        ),
                      );
                      if (!context.mounted) return;
                      toast(context, s['copied']);
                    },
                    icon: const Icon(Icons.copy, size: 18),
                    label: Text(s['copy']),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => SharePlus.instance.share(
                      ShareParams(
                        text:
                            '${letterText(letter.subject(isAr), isAr)}\n\n${letterText(letter.body(isAr), isAr)}',
                        subject: letterText(letter.subject(isAr), isAr),
                      ),
                    ),
                    icon: const Icon(Icons.ios_share, size: 18),
                    label: Text(s['share']),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
