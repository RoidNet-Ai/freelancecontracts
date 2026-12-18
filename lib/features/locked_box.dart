import 'package:material_ui/material_ui.dart';

import '../core/ads/rewarded.dart';
import '../core/app_config.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../widgets.dart';
import 'paywall_page.dart';

/// The locked state of one item, the same everywhere: watch one short
/// ad to open this exact item, or see Pro. The rewarded entry is here
/// before the free slice runs out, not only after it.
class LockedBox extends StatefulWidget {
  const LockedBox({super.key, required this.store, required this.itemId});

  final Store store;
  final String itemId;

  @override
  State<LockedBox> createState() => _LockedBoxState();
}

class _LockedBoxState extends State<LockedBox> {
  bool _watching = false;

  Future<void> _watch() async {
    setState(() => _watching = true);
    final earned = await Rewarded.show();
    if (!mounted) return;
    setState(() => _watching = false);
    if (earned) {
      await widget.store.addRewardedUnlock(widget.itemId);
      if (!mounted) return;
      toast(context, s['rewardedDone']);
    } else {
      toast(context, s['rewardedUnavailable']);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE6DDCE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const ProTag(),
              const SizedBox(width: 8),
              Expanded(
                child: Text(s['lockedTitle'],
                    style: theme.textTheme.titleMedium),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            s['lockedBody'],
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: const Color(0xFF6B6255)),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _watching ? null : _watch,
            icon: const Icon(Icons.play_circle_outline, size: 20),
            label: Text(s['rewardedButton']),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => showPaywall(context, widget.store),
            child: Text(s['unlock']),
          ),
        ],
      ),
    );
  }
}

/// The rewarded entry shown at the top of each library, with the free
/// count beside it, so it is visible before the free slice runs out.
class FreeSliceBar extends StatelessWidget {
  const FreeSliceBar({
    super.key,
    required this.free,
    required this.total,
  });

  final int free;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3ECE1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE6DDCE)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.lock_open_outlined,
              size: 20, color: AppConfig.accent),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s['freeCount']
                      .replaceAll('{free}', '$free')
                      .replaceAll('{total}', '$total'),
                  style: theme.textTheme.titleMedium
                      ?.copyWith(color: AppConfig.seed),
                ),
                const SizedBox(height: 2),
                Text(
                  '${s['rewardedTitle']}. ${s['rewardedBody']}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF5F574A),
                    height: 1.45,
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
