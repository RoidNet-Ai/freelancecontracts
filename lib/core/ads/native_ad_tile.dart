import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../billing.dart';
import 'ad_config.dart';
import 'ads_init.dart';

/// A native ad inside a list, rendered by the app's own platform factory
/// ('listTile': Android ListTileNativeAdFactory and iOS
/// ListTileNativeAdFactory, both with a real MediaView for the main
/// image/video and a visible Ad badge). Collapses to nothing until an
/// ad has actually loaded, and never shows to Pro.
class NativeAdTile extends StatefulWidget {
  const NativeAdTile({super.key});

  @override
  State<NativeAdTile> createState() => _NativeAdTileState();
}

class _NativeAdTileState extends State<NativeAdTile> {
  NativeAd? _ad;
  bool _loaded = false;
  bool _requested = false;
  int _retries = 0;

  void _load() {
    if (_requested || !mounted || kIsWeb) return;
    if (!AdConfig.nativeConfigured || Billing.isPro.value) return;
    _requested = true;
    final ad = NativeAd(
      adUnitId: AdConfig.nativeUnitId,
      factoryId: 'listTile',
      request: const AdRequest(nonPersonalizedAds: true),
      listener: NativeAdListener(
        onAdLoaded: (_) {
          debugPrint('Ads: native loaded');
          if (mounted) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('Ads: native load failed ${error.code}');
          ad.dispose();
          if (mounted && _retries < 3) {
            _retries++;
            _requested = false;
            Future<void>.delayed(Duration(seconds: 10 * _retries), () {
              if (mounted) _load();
            });
          }
        },
      ),
    );
    _ad = ad;
    ad.load();
  }

  @override
  void initState() {
    super.initState();
    Billing.isPro.addListener(_onProChanged);
    AdsInit.whenReady().then((_) {
      if (mounted) _load();
    });
  }

  void _onProChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    Billing.isPro.removeListener(_onProChanged);
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Billing.isPro.value) return const SizedBox.shrink();
    final ad = _ad;
    if (!_loaded || ad == null) return const SizedBox.shrink();
    return Card(
      clipBehavior: Clip.antiAlias,
      child: SizedBox(height: 300, child: AdWidget(ad: ad)),
    );
  }
}
