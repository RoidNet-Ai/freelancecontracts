import 'package:material_ui/material_ui.dart';

import '../content/clauses.dart';
import '../core/access.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import 'locked_box.dart';

/// Pick extra clauses to add to the contract being built. Free clauses
/// (and any opened with a rewarded ad or Pro) can be picked. A locked
/// clause cannot be picked: tapping it shows the lock page instead, so
/// paid wording never leaks into a built contract. Fail-closed.
class ClausePickerPage extends StatefulWidget {
  const ClausePickerPage({super.key, required this.store, required this.selected});

  final Store store;
  final Set<String> selected;

  @override
  State<ClausePickerPage> createState() => _ClausePickerPageState();
}

class _ClausePickerPageState extends State<ClausePickerPage> {
  late final Set<String> _picked = {...widget.selected};
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final isAr = s.isAr;
    final q = _query.trim().toLowerCase();
    final visible = clauses.where((c) {
      if (q.isEmpty) return true;
      return c.title(isAr).toLowerCase().contains(q) ||
          c.plain(isAr).toLowerCase().contains(q);
    }).toList();
    return Scaffold(
      appBar: AppBar(title: Text(s['addClauses'])),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NoteBox(s['addClausesExplain'], icon: Icons.info_outline),
                const SizedBox(height: 12),
                TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: s['searchClausesHint'],
                    prefixIcon: const Icon(Icons.search, size: 20),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              itemCount: visible.length,
              itemBuilder: (context, i) {
                final Clause clause = visible[i];
                final locked = Access.clauseLocked(widget.store, clause.id);
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: locked
                        ? const Icon(Icons.lock_outline)
                        : Checkbox(
                            value: _picked.contains(clause.id),
                            onChanged: (v) => setState(() {
                              if (v == true) {
                                _picked.add(clause.id);
                              } else {
                                _picked.remove(clause.id);
                              }
                            }),
                          ),
                    title: Text(clause.title(isAr)),
                    subtitle: Text(
                      locked ? s['lockedTitle'] : clause.plain(isAr),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () {
                      if (locked) {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => Scaffold(
                              appBar: AppBar(title: Text(clause.title(isAr))),
                              body: ListView(
                                padding: const EdgeInsets.all(20),
                                children: [
                                  LockedBox(store: widget.store, itemId: clause.id),
                                ],
                              ),
                            ),
                          ),
                        ).then((_) {
                          if (mounted) setState(() {});
                        });
                      } else {
                        setState(() {
                          if (!_picked.remove(clause.id)) _picked.add(clause.id);
                        });
                      }
                    },
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(_picked),
                child: Text('${s['done']} (${_picked.length})'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
