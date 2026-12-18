import 'package:material_ui/material_ui.dart';

import '../content/clause_examples.dart';
import '../content/clause_extras.dart';
import '../core/access.dart';
import '../core/ads/interstitial.dart';
import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets/art.dart';
import 'locked_box.dart';

/// A clause in four steps: what it means, when to insist, what they will say,
/// and the wording to paste. One idea and one picture per screen.
class ClauseFlow extends StatefulWidget {
  const ClauseFlow({super.key, required this.clause, required this.store});

  final Clause clause;
  final Store store;

  @override
  State<ClauseFlow> createState() => _ClauseFlowState();
}

class _ClauseFlowState extends State<ClauseFlow> {
  int _step = 0;

  @override
  Widget build(BuildContext context) {
    // Rebuild when Pro or a rewarded unlock changes, so opening this
    // clause takes effect on the page the user is already looking at.
    return ValueListenableBuilder<bool>(
      valueListenable: Billing.isPro,
      builder: (context, _, _) => ValueListenableBuilder<Set<String>>(
        valueListenable: widget.store.rewardedUnlocks,
        builder: (context, _, _) => _build(context),
      ),
    );
  }

  Widget _build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final c = widget.clause;
    final tint = tintFor(c.groupId);
    final pushback = clausePushbacks[c.id];
    final example = clauseExamples[c.id];
    final o = isAr ? 1 : 0;
    final steps = <_Step>[
      _Step(motifForGroup(c.groupId), s['flowMeans'],
          body: c.plain(isAr),
          extraLabel: s['flowExample'],
          extra: example?[o],
          extraMotif: Motif.people),
      _Step(Motif.calendar, s['flowWhen'],
          body: c.use(isAr),
          extraLabel: s['flowRisk'],
          extra: example?[2 + o],
          extraMotif: Motif.bell),
      _Step(Motif.chat, s['flowPushback'],
          quote: pushback == null || pushback.length < 2
              ? null
              : pushback[isAr ? 1 : 0]),
      _Step(Motif.pencil, s['flowWording'], body: c.text(isAr), paste: true),
    ];
    final step = steps[_step];
    final last = _step == steps.length - 1;
    // Fail-closed: a locked clause shows the lock, never the wording,
    // however this page was reached.
    if (Access.clauseLocked(widget.store, c.id)) {
      return Scaffold(
        backgroundColor: Pal.paper,
        appBar: AppBar(title: Text(c.title(isAr))),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(c.plain(isAr),
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.65)),
            const SizedBox(height: 18),
            LockedBox(store: widget.store, itemId: c.id),
          ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: Pal.paper,
      appBar: AppBar(title: Text(c.title(isAr))),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Row(
                children: [
                  for (var i = 0; i < steps.length; i++)
                    Expanded(
                      child: Container(
                        height: 7,
                        margin: const EdgeInsetsDirectional.only(end: 6),
                        decoration: BoxDecoration(
                          color: i <= _step ? tint.base : Pal.line,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  const SizedBox(width: 4),
                  Text(
                    s['flowStep']
                        .replaceAll('{n}', '${_step + 1}')
                        .replaceAll('{total}', '${steps.length}'),
                    style: theme.textTheme.labelMedium
                        ?.copyWith(color: Pal.muted),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                children: [
                  _StepPicture(step: step, tint: tint, number: _step + 1),
                  const SizedBox(height: 22),
                  Text(step.title,
                      style: theme.textTheme.headlineSmall?.copyWith(color: AppConfig.seed)),
                  const SizedBox(height: 10),
                  if (step.body != null && !step.paste)
                    Text(step.body!,
                        style:
                            theme.textTheme.bodyLarge?.copyWith(height: 1.65)),
                  if (step.paste)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Pal.sheet,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Pal.navy, width: 1.4),
                      ),
                      child: Text(step.body!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                              height: 1.7, color: const Color(0xFF23221F))),
                    ),
                  if (step.quote != null) ..._bubbles(step.quote!, theme, tint),
                  if (step.extra != null) ...[
                    const SizedBox(height: 20),
                    _ExtraCard(
                      label: step.extraLabel!,
                      text: step.extra!,
                      motif: step.extraMotif!,
                      tint: tint,
                    ),
                  ],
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
                    if (_step > 0) const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          if (last) {
                            Navigator.of(context).pop();
                            Interstitial.maybeShow();
                          } else {
                            setState(() => _step++);
                          }
                        },
                        child: Text(last ? s['done'] : s['next']),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The stored line is "Client: ... You: ..."; show it as two chat bubbles.
  List<Widget> _bubbles(String q, ThemeData theme, Tint tint) {
    final marker = s.isAr ? 'أنت:' : 'You:';
    final at = q.indexOf(marker);
    final theirs = (at < 0 ? q : q.substring(0, at)).trim();
    final yours = at < 0 ? '' : q.substring(at + marker.length).trim();
    Widget bubble(String text, bool mine) => Align(
          alignment: mine
              ? AlignmentDirectional.centerEnd
              : AlignmentDirectional.centerStart,
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            constraints: const BoxConstraints(maxWidth: 330),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: mine ? Pal.navy : Colors.white,
              borderRadius: BorderRadiusDirectional.only(
                topStart: const Radius.circular(18),
                topEnd: const Radius.circular(18),
                bottomStart: Radius.circular(mine ? 18 : 4),
                bottomEnd: Radius.circular(mine ? 4 : 18),
              ),
              border: Border.all(color: Pal.navy, width: 1.2),
            ),
            child: Text(
              text,
              style: theme.textTheme.bodyLarge?.copyWith(
                  height: 1.5, color: mine ? Colors.white : Pal.navy),
            ),
          ),
        );
    return [
      bubble(theirs, false),
      if (yours.isNotEmpty) bubble(yours, true),
    ];
  }
}

class _StepPicture extends StatelessWidget {
  const _StepPicture(
      {required this.step, required this.tint, required this.number});

  final _Step step;
  final Tint tint;
  final int number;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 230,
      decoration: BoxDecoration(
        color: tint.soft,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            right: -30,
            top: -30,
            child: CircleAvatar(
                radius: 80, backgroundColor: tint.base.withValues(alpha: 0.14)),
          ),
          Positioned(
            left: -20,
            bottom: -40,
            child: CircleAvatar(
                radius: 70, backgroundColor: tint.base.withValues(alpha: 0.1)),
          ),
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Pal.sheet,
              shape: BoxShape.circle,
              border: Border.all(color: Pal.navy, width: 1.6),
            ),
            alignment: Alignment.center,
            child: MotifArt(step.motif, size: 100, accent: tint.base),
          ),
          PositionedDirectional(
            start: 16,
            top: 14,
            child: Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration:
                  const BoxDecoration(color: Pal.navy, shape: BoxShape.circle),
              child: Text('$number',
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Step {
  const _Step(this.motif, this.title,
      {this.body,
      this.quote,
      this.paste = false,
      this.extraLabel,
      this.extra,
      this.extraMotif});

  final Motif motif;
  final String title;
  final String? body;
  final String? quote;
  final bool paste;
  final String? extraLabel;
  final String? extra;
  final Motif? extraMotif;
}

/// A tinted card with a small picture: the worked example, or what goes
/// wrong without the clause.
class _ExtraCard extends StatelessWidget {
  const _ExtraCard({
    required this.label,
    required this.text,
    required this.motif,
    required this.tint,
  });

  final String label;
  final String text;
  final Motif motif;
  final Tint tint;

  @override
  Widget build(BuildContext context) {
    // Rebuild when Pro or a rewarded unlock changes, so opening this
    // clause takes effect on the page the user is already looking at.
    return ValueListenableBuilder<bool>(
      valueListenable: Billing.isPro,
      builder: (context, _, _) => ValueListenableBuilder<Set<String>>(
        valueListenable: widget.store.rewardedUnlocks,
        builder: (context, _, _) => _build(context),
      ),
    );
  }

  Widget _build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tint.soft,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 62,
            height: 62,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Pal.sheet,
              shape: BoxShape.circle,
              border: Border.all(color: Pal.navy, width: 1.4),
            ),
            child: MotifArt(motif, size: 46, accent: tint.base),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: theme.textTheme.labelLarge
                        ?.copyWith(color: tint.base, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text(text,
                    style: theme.textTheme.bodyLarge
                        ?.copyWith(height: 1.65, color: Pal.navy)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
