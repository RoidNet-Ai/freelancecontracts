import 'package:material_ui/material_ui.dart';

import '../content/groups.dart';
import '../content/templates.dart';
import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import 'checklist_page.dart';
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
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.appName,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: AppConfig.seed,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          s.tagline,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF6B6255),
                          ),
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
                                icon: Icons.checklist_rtl,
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
                                icon: Icons.bookmark_border,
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
                                icon: Icons.calculate_outlined,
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
                        final locked = !pro &&
                            !Billing.freeTemplateIds.contains(template.id);
                        return ContentTile(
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
        ),
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({
    required this.icon,
    required this.label,
    required this.onTap,
    this.badge,
  });

  final IconData icon;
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
                Icon(icon, size: 20, color: AppConfig.seed),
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
