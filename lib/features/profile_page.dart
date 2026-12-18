import 'package:material_ui/material_ui.dart';

import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';

/// The freelancer's own saved details. Saved once here, they fill the
/// contract form and the letters automatically. Edit or delete them at
/// any time with the clear text buttons; nothing leaves this device.
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.store});

  final Store store;

  static const List<String> keys = [
    'freelancer',
    'jurisdiction',
    'terms',
    'lateFee',
    'revisions',
  ];

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    final profile = widget.store.profile;
    for (final key in ProfilePage.keys) {
      _controllers[key] = TextEditingController(text: profile[key] ?? '');
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    await widget.store.setProfile({
      for (final e in _controllers.entries) e.key: e.value.text.trim(),
    });
    if (!mounted) return;
    toast(context, s['profileSaved']);
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s['deleteProfile']),
        content: Text(s['deleteProfileBody']),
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
      await widget.store.clearProfile();
      for (final c in _controllers.values) {
        c.clear();
      }
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(s['myProfile'])),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          NoteBox(s['profileExplain'], icon: Icons.person_outline),
          const SizedBox(height: 18),
          for (final key in ProfilePage.keys) ...[
            Text(
              s[fieldSpec(key).labelKey],
              style: theme.textTheme.labelLarge,
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _controllers[key],
              decoration: InputDecoration(hintText: s[fieldSpec(key).hintKey]),
            ),
            const SizedBox(height: 14),
          ],
          FilledButton(onPressed: _save, child: Text(s['save'])),
          const SizedBox(height: 8),
          TextButton(onPressed: _delete, child: Text(s['deleteProfile'])),
        ],
      ),
    );
  }
}
