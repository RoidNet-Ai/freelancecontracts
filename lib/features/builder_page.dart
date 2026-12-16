import 'package:material_ui/material_ui.dart';

import '../contract_engine.dart';
import '../core/app_config.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'preview_page.dart';

/// The form that turns a template into a contract. Only the fields the chosen
/// template actually uses are asked for, in the order the wording mentions
/// them.
class BuilderPage extends StatefulWidget {
  const BuilderPage({super.key, required this.template, required this.store});

  final ContractTemplate template;
  final Store store;

  @override
  State<BuilderPage> createState() => _BuilderPageState();
}

class _BuilderPageState extends State<BuilderPage> {
  late final List<String> _keys = widget.template.placeholders;
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    for (final key in _keys) {
      _controllers[key] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Map<String, String> get _values => {
    for (final entry in _controllers.entries) entry.key: entry.value.text,
  };

  void _build() {
    if (!isReadyToBuild(widget.template, _values)) {
      toast(context, s['emptyContract']);
      return;
    }
    final filled = fillContract(widget.template.body(s.isAr), _values);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PreviewPage(
          template: widget.template,
          body: filled,
          store: widget.store,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.template.title(s.isAr))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Row(
            children: [
              DocCover(
                motif: motifForTemplate(widget.template.id),
                groupId: widget.template.groupId,
                width: 58,
                height: 74,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  widget.template.summary(s.isAr),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF6B6255),
                    height: 1.45,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            s['placeholdersNote'],
            style: theme.textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF6B6255),
            ),
          ),
          const SizedBox(height: 18),
          for (final key in _keys) ...[
            _Field(
              spec: fieldSpec(key),
              controller: _controllers[key]!,
              required: key == 'freelancer' || key == 'client',
              multiline: key == 'scope' || key == 'notes',
            ),
            const SizedBox(height: 14),
          ],
          const SizedBox(height: 4),
          FilledButton.icon(
            onPressed: _build,
            icon: const Icon(Icons.visibility_outlined, size: 20),
            label: Text(s['build']),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.spec,
    required this.controller,
    required this.required,
    required this.multiline,
  });

  final FieldSpec spec;
  final TextEditingController controller;
  final bool required;
  final bool multiline;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              s[spec.labelKey],
              style: theme.textTheme.labelLarge?.copyWith(
                color: AppConfig.seed,
              ),
            ),
            if (required) ...[
              const SizedBox(width: 6),
              Text(
                '*',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppConfig.accent,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          minLines: multiline ? 3 : 1,
          maxLines: multiline ? 6 : 1,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(hintText: s[spec.hintKey]),
        ),
      ],
    );
  }
}
