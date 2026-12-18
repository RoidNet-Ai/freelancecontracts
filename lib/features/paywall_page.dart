import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart' show Package;

import '../content/clauses.dart';
import '../content/letters.dart';
import '../content/templates.dart';
import '../widgets/art.dart';
import '../core/access.dart';
import '../core/ads/ad_config.dart';
import '../core/ads/fullscreen_ads.dart';
import '../core/app_config.dart';
import '../widgets.dart';
import '../core/billing.dart';
import '../core/iap_config.dart';
import '../core/store.dart';
import '../core/strings.dart';
import 'package:url_launcher/url_launcher.dart';

/// The offer. It opens on what Pro unlocks, not on a countdown: nobody buys
/// contract software because a timer said so.
///
/// Closing the first paywall immediately shows the discount offer with
/// its real store prices; closing that page goes home. Buying on either
/// page ends the flow.
Future<void> showPaywall(
  BuildContext context,
  Store store, {
  bool once = false,
}) async {
  FullscreenAds.blocked = true;
  try {
    await Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => PaywallPage(store: store, dismissible: true),
      ),
    );
    if (!context.mounted || Billing.isPro.value) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) =>
            PaywallPage(store: store, dismissible: true, discount: true),
      ),
    );
  } finally {
    FullscreenAds.blocked = false;
  }
}

class PaywallPage extends StatefulWidget {
  const PaywallPage({
    super.key,
    required this.store,
    this.dismissible = true,
    this.discount = false,
  });

  final Store store;
  final bool dismissible;

  /// True for the downsell page shown after the first paywall closes.
  final bool discount;

  @override
  State<PaywallPage> createState() => _PaywallPageState();
}

class _PaywallPageState extends State<PaywallPage> {
  List<Package> _packages = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final packages = widget.discount
        ? await Billing.discountPackages()
        : await Billing.packages();
    if (!mounted) return;
    setState(() {
      _packages = packages;
      _loading = false;
    });
  }

  String _price(Package package) => package.storeProduct.priceString;

  Future<void> _buy(Package package) async {
    final outcome = await Billing.purchase(widget.store, package);
    if (!mounted) return;
    if (outcome == PurchaseOutcome.bought) {
      Navigator.of(context).pop();
      return;
    }
    if (outcome == PurchaseOutcome.unavailable) {
      toast(context, s['paywallUnavailable']);
    }
    // Cancelled: the user backed out of the store sheet; stay quiet.
  }

  Future<void> _restore() async {
    final ok = await Billing.restore(widget.store);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
    } else {
      toast(context, s['paywallUnavailable']);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rows = [
      (Icons.description_outlined, s['homeTemplates'], '${templates.length}'),
      (Icons.rule_folder_outlined, s['homeClauses'], '${clauses.length}'),
      (Icons.mail_outline, s['homeLetters'], '${letters.length}'),
      // The tools are free for everyone, and the line under this list says so.
      // A count in the paid column put them inside what Pro sells.
      (Icons.calculate_outlined, s['homeTools'], s['free']),
    ];
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          if (widget.dismissible)
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close),
              tooltip: s['paywallClose'],
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
        children: [
          SceneArt(Scene.pro, tint: tintFor('project'), dark: true, height: 150),
          const SizedBox(height: 16),
          Text(widget.discount ? s['discountTitle'] : s['paywallTitle'],
              style: theme.textTheme.displaySmall),
          const SizedBox(height: 10),
          Text(
            widget.discount ? s['discountBody'] : s['paywallPro'],
            style: theme.textTheme.bodyLarge?.copyWith(
              color: const Color(0xFF4A443A),
            ),
          ),
          const SizedBox(height: 20),
          for (final (icon, label, count) in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppConfig.seed.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, size: 20, color: AppConfig.seed),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(label, style: theme.textTheme.titleMedium),
                  ),
                  Text(
                    count,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppConfig.accent,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Text(
            s['paywallFree']
                .replaceAll('{contracts}', '${Access.freeTemplateIds.length}')
                .replaceAll('{clauses}', '${Access.freeClauseIds.length}')
                .replaceAll('{letters}', '${Access.freeLetterIds.length}'),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF6B6255),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          if (AdConfig.isConfigured)
            Text(
              s['adsOff'],
              style: theme.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF6B6255),
              ),
            ),
          const SizedBox(height: 18),
          if (_loading)
            const Center(child: CircularProgressIndicator())
          else if (_packages.isEmpty)
            NoteBox(
              widget.discount
                  ? s['discountUnavailable']
                  : s['paywallUnavailable'],
              icon: Icons.info_outline,
            )
          else
            for (final package in _packages)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _PlanCard(
                  title: isLifetime(package)
                      ? s['paywallLifetime']
                      : s['paywallYearly'],
                  price: _price(package),
                  highlight:
                      isLifetime(package),
                  onTap: () => _buy(package),
                ),
              ),
          const SizedBox(height: 6),
          TextButton(
            onPressed: _restore,
            child: Text(s['paywallRestore']),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              TextButton(
                onPressed: () => launchUrl(
                  Uri.parse(AppConfig.termsOfUseUrl),
                  mode: LaunchMode.externalApplication,
                ),
                child: Text(s['paywallTerms']),
              ),
              TextButton(
                onPressed: () => launchUrl(
                  Uri.parse(AppConfig.privacyPolicyUrl),
                  mode: LaunchMode.externalApplication,
                ),
                child: Text(s['paywallPrivacy']),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            s['disclaimer'],
            style: theme.textTheme.bodySmall?.copyWith(
              color: const Color(0xFF7A7266),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// True for the lifetime unlock, whatever the store calls it: Google Play
/// uses the bare id and the App Store puts the bundle prefix in front.
bool isLifetime(Package package) {
  final id = package.storeProduct.identifier;
  return id == IapConfig.lifetime ||
      id.endsWith('.${IapConfig.lifetime}') ||
      id == IapConfig.lifetimeDiscount ||
      id.endsWith('.${IapConfig.lifetimeDiscount}');
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.price,
    required this.highlight,
    required this.onTap,
  });

  final String title;
  final String price;
  final bool highlight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        decoration: BoxDecoration(
          color: highlight ? AppConfig.seed : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: highlight ? AppConfig.seed : const Color(0xFFE0D6C6),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // A Wrap, not a Row: the "best value" badge moves to its
                  // own line instead of pushing the card wider than the
                  // screen when the plan name and the price are long.
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: highlight ? Colors.white : AppConfig.seed,
                        ),
                      ),
                      if (highlight)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppConfig.accent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            s['paywallBest'],
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // A wide currency ("SAR 1,234.00", "CHF 1’299.00") must shrink to
            // the space left, never push the card wider than the screen.
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  price,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: highlight ? Colors.white : AppConfig.seed,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
