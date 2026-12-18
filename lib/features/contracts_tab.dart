import 'package:material_ui/material_ui.dart';

import '../content/groups.dart';
import '../content/templates.dart';
import '../core/app_config.dart';
import '../core/access.dart';
import '../core/ads/native_ad_tile.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'checklist_page.dart';
import 'favorites_page.dart';
import 'profile_page.dart';
import 'locked_box.dart';
import 'saved_page.dart';
import 'template_page.dart';
import 'tools_page.dart';

class ContractsTab extends StatefulWidget {
  const ContractsTab({super.key, required this.store});

  final Store store;

  @override
  State<ContractsTab> createState() => _ContractsTabState();
}

class _ContractsTabState extends State<ContractsTab> {
  String _query = '';
  String _group = 'all';

  List<ContractTemplate> get _visible {
    final isAr = s.isAr;
    final q = _query.trim().toLowerCase();
    return templates.where((t) {
      if (_group != 'all' && t.groupId != _group) return false;
      if (q.isEmpty) return true;
      return t.title(isAr).toLowerCase().contains(q) ||
          t.summary(isAr).toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final visible = _visible;
    final groups = [
      ('all', s['all']),
      for (final g in templateGroups) (g.id, g.name(isAr)),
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
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeroBanner(
                          scene: Scene.contracts,
                          title: s.appName,
                          line: s['heroContracts'],
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          onChanged: (value) => setState(() => _query = value),
                          decoration: InputDecoration(
                            hintText: s['searchHint'],
                            prefixIcon: const Icon(Icons.search, size: 20),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: _QuickCard(
                                motif: Motif.checklist,
                                label: s['homeChecklist'],
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ChecklistPage(store: widget.store),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _QuickCard(
                                motif: Motif.bookmark,
                                label: s['homeSaved'],
                                badge: '${widget.store.saved.length}',
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        SavedPage(store: widget.store),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _QuickCard(
                                motif: Motif.calc,
                                label: s['homeTools'],
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const ToolsPage(),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: _QuickCard(
                                motif: Motif.bookmark,
                                label: s['favorites'],
                                badge: '${widget.store.favorites.length}',
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        FavoritesPage(store: widget.store),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _QuickCard(
                                motif: Motif.people,
                                label: s['myProfile'],
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ProfilePage(store: widget.store),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Expanded(child: SizedBox.shrink()),
                          ],
                        ),
                        if (!pro) ...[
                          const SizedBox(height: 14),
                          FreeSliceBar(
                            free: Access.freeTemplateIds.length,
                            total: templates.length,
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
                if (visible.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Text(
                        s['noResults'],
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 26),
                    sliver: SliverList.separated(
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, i) {
                        final template = visible[i];
                        final locked =
                            Access.templateLocked(widget.store, template.id);
                        final tile = ContentTile(
                          cover: DocCover(
                            motif: motifForTemplate(template.id),
                            groupId: template.groupId,
                          ),
                          title: template.title(isAr),
                          subtitle: template.summary(isAr),
                          locked: locked,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TemplatePage(
                                template: template,
                                store: widget.store,
                                locked: locked,
                              ),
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
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                    child: NoteBox(s.disclaimerText),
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

class _QuickCard extends StatelessWidget {
  const _QuickCard({
    required this.motif,
    required this.label,
    required this.onTap,
    this.badge,
  });

  final Motif motif;
  final String label;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE6DDCE)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                MotifArt(motif, size: 44),
                const Spacer(),
                if (badge != null && badge != '0')
                  Text(
                    badge!,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: AppConfig.accent,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                color: const Color(0xFF3C3730),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
