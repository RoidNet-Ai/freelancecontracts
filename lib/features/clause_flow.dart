import 'package:material_ui/material_ui.dart';

import '../content/clause_extras.dart';
import '../core/app_config.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets/glyphs.dart';

/// A clause in four steps: what it means, when to insist, what they will say,
/// and the wording to paste. One idea per screen, with the progress visible.
class ClauseFlow extends StatefulWidget {
  const ClauseFlow({super.key, required this.clause});

  final Clause clause;

  @override
  State<ClauseFlow> createState() => _ClauseFlowState();
}

class _ClauseFlowState extends State<ClauseFlow> {
  int _step = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final c = widget.clause;
    final pushback = clausePushbacks[c.id];
    final steps = <_Step>[
      _Step(Glyph.situation, s['flowMeans'], body: c.plain(isAr)),
      _Step(Glyph.prepare, s['flowWhen'], body: c.use(isAr)),
      _Step(Glyph.say, s['flowPushback'],
          quotes: pushback == null || pushback.length < 2
              ? const []
              : [pushback[isAr ? 1 : 0]]),
      _Step(Glyph.close, s['flowWording'], body: c.text(isAr)),
    ];
    final step = steps[_step];
    final last = _step == steps.length - 1;
    return Scaffold(
      appBar: AppBar(title: Text(c.title(isAr))),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: (_step + 1) / steps.length,
                        minHeight: 6,
                        backgroundColor: const Color(0x14000000),
                        valueColor:
                            AlwaysStoppedAnimation<Color>(AppConfig.seed),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    s['flowStep']
                        .replaceAll('{n}', '${_step + 1}')
                        .replaceAll('{total}', '${steps.length}'),
                    style: theme.textTheme.labelMedium
                        ?.copyWith(color: const Color(0xFF5E6659)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                children: [
                  Center(
                    child: AppGlyph(step.glyph,
                        size: 108, accent: AppConfig.seed),
                  ),
                  const SizedBox(height: 16),
                  Text(step.title,
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(color: AppConfig.seed)),
                  const SizedBox(height: 12),
                  if (step.body != null)
                    Text(step.body!,
                        style:
                            theme.textTheme.bodyLarge?.copyWith(height: 1.6)),
                  for (final q in step.quotes)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppConfig.seed.withValues(alpha: 0.07),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(q,
                          style:
                              theme.textTheme.bodyLarge?.copyWith(height: 1.5)),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: SizedBox(
                height: 48,
                child: Row(
                  children: [
                    if (_step > 0)
                      TextButton(
                        onPressed: () => setState(() => _step--),
                        child: Text(s['back']),
                      ),
                    const Spacer(),
                    Flexible(child: FilledButton(
                      onPressed: () {
                        if (last) {
                          Navigator.of(context).pop();
                        } else {
                          setState(() => _step++);
                        }
                      },
                      child: Text(last ? s['done'] : s['next']),
                    )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Step {
  const _Step(this.glyph, this.title, {this.body, this.quotes = const []});

  final Glyph glyph;
  final String title;
  final String? body;
  final List<String> quotes;
}
