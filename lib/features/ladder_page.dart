import 'package:material_ui/material_ui.dart';

import '../content/ladder.dart';
import '../core/app_config.dart';
import '../core/strings.dart';
import '../widgets.dart';
import '../widgets/art.dart';

/// The late-payment ladder: what to do on which day, and what to say.
class LadderPage extends StatelessWidget {
  const LadderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return Scaffold(
      appBar: AppBar(title: Text(s['ladderTitle'])),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            SceneArt(Scene.ladder, tint: tintFor('ending'), dark: true),
            const SizedBox(height: 14),
            Text(
              s['ladderLead'],
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: const Color(0xFF5E6659)),
            ),
            const SizedBox(height: 12),
            for (final step in paymentLadder)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppConfig.seed.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                step.when(isAr),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: AppConfig.seed,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                step.title(isAr),
                                style: theme.textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(step.body(isAr),
                            style: theme.textTheme.bodyMedium),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppConfig.seed.withValues(alpha: 0.07),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(step.words(isAr),
                              style: theme.textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            NoteBox(s.disclaimerText),
          ],
        ),
      ),
    );
  }
}
