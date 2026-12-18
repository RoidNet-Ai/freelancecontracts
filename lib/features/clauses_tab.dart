import 'package:material_ui/material_ui.dart';

import 'clause_flow.dart';

import 'package:flutter/services.dart';

import '../content/clauses.dart';
import '../content/groups.dart';
import '../core/access.dart';
import '../core/ads/native_ad_tile.dart';
import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'locked_box.dart';

class ClausesTab extends StatefulWidget {
  const ClausesTab({super.key, required this.store});

  final Store store;

  @override
  State<ClausesTab> createState() => _ClausesTabState();
}

class _ClausesTabState extends State<ClausesTab> {
  String _query = '';
  String _group = 'all';

  @override
  Widget build(BuildContext context) {
    final isAr = s.isAr;
    final q = _query.trim().toLowerCase();
    final visible = clauses.where((c) {
      if (_group != 'all' && c.groupId != _group) return false;
      if (q.isEmpty) return true;
      return c.title(isAr).toLowerCase().contains(q) ||
          c.plain(isAr).toLowerCase().contains(q);
    }).toList();
    final groups = [
      ('all', s['all']),
      for (final g in clauseGroups) (g.id, g.name(isAr)),
    ];
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ValueListenableBuilder<bool>(
          valueListenable: Billing.isPro,
          builder: (context, pro, _) {
            return ValueListenableBuilder<Set<String>>(
              valueListenable: widget.store.rewardedUnlocks,
              builder: (context, _, _) {
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeroBanner(
                          scene: Scene.clauses,
                          title: s.appName,
                          line: s['heroClausesCount'].replaceAll(
                            '{n}',
                            '${clauses.length}',
                          ),
                          tint: tintFor('scope'),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          onChanged: (value) => setState(() => _query = value),
                          decoration: InputDecoration(
                            hintText: s['searchHint'],
                            prefixIcon: const Icon(Icons.search, size: 20),
                          ),
                        ),
                        if (!pro) ...[
                          const SizedBox(height: 14),
                          FreeSliceBar(
                            free: Access.freeClauseIds.length,
                            total: clauses.length,
                          ),
                        ],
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
                      final clause = visible[i];
                      final locked =
                          Access.clauseLocked(widget.store, clause.id);
                      final inGroup = clauses
                          .where((x) => x.groupId == clause.groupId)
                          .toList()
                          .indexOf(clause);
                      final tile = ContentTile(
                        cover: DocCover(
                          motif: motifForGroup(clause.groupId, inGroup),
                          groupId: clause.groupId,
                          width: 64,
                          height: 82,
                        ),
                        title: clause.title(isAr),
                        subtitle: clause.plain(isAr),
                        locked: locked,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ClauseFlow(
                                clause: clause, store: widget.store),
                          ),
                        ),
                      );
                      if (i == 4 && !pro) {
                        return Column(
                          children: [
                            tile,
                            const SizedBox(height: 10),
                            const NativeAdTile(),
                          ],
                        );
                      }
                      return tile;
                    },
                  ),
                ),
              ],
            );
              },
            );
          },
        ),
      ),
    );
  }
}

class ClausePage extends StatelessWidget {
  const ClausePage({
    super.key,
    required this.clause,
    required this.store,
    required this.locked,
  });

  final Clause clause;
  final Store store;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return Scaffold(
      appBar: AppBar(
        title: Text(groupName(clauseGroups, clause.groupId, isAr)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(clause.title(isAr), style: theme.textTheme.displaySmall),
          const SizedBox(height: 18),
          if (Access.clauseLocked(store, clause.id))
            LockedBox(store: store, itemId: clause.id)
          else ...[
            _Block(
              label: s['whatItMeans'],
              body: clause.plain(isAr),
              icon: Icons.lightbulb_outline,
            ),
            _Block(
              label: s['whenToUse'],
              body: clause.use(isAr),
              icon: Icons.place_outlined,
            ),
            SectionTitle(s['sampleWording']),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE6DDCE)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SelectableText(
                    clause.text(isAr),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.7,
                      color: const Color(0xFF23221F),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton.icon(
                      onPressed: () async {
                        await Clipboard.setData(
                          ClipboardData(text: clause.text(isAr)),
                        );
                        if (!context.mounted) return;
                        toast(context, s['copied']);
                      },
                      icon: const Icon(Icons.copy, size: 16),
                      label: Text(s['copy']),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            NoteBox(s.disclaimerText),
          ],
        ],
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.label, required this.body, required this.icon});

  final String label;
  final String body;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppConfig.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppConfig.seed,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.6,
                    color: const Color(0xFF3C3730),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

