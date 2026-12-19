import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../billing.dart';
import 'ad_config.dart';
import 'ads_init.dart';
import 'fullscreen_ads.dart';

/// One interstitial, preloaded and shown on a natural break (a contract
/// saved, a clause finished), never on launch and never twice in a row.
/// Pro removes it entirely.
class Interstitial {
  Interstitial._();

  static InterstitialAd? _ad;
  static bool _loading = false;
  static int _shown = 0;
  static DateTime? _lastShown;

  static int get shownCount => _shown;

  static Future<void> preload() async {
    if (!AdConfig.interstitialConfigured || Billing.isPro.value) return;
    if (_ad != null || _loading) return;
    _loading = true;
    await AdsInit.whenReady();
    if (!AdsInit.adsReady.value || Billing.isPro.value) {
      _loading = false;
      return;
    }
    try {
      await InterstitialAd.load(
        adUnitId: AdConfig.interstitialUnitId,
        request: const AdRequest(nonPersonalizedAds: true),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            _ad = ad;
            _loading = false;
            debugPrint('Ads: interstitial loaded');
          },
          onAdFailedToLoad: (error) {
            _ad = null;
            _loading = false;
            debugPrint('Ads: interstitial load failed ${error.code}');
          },
        ),
      );
    } catch (e) {
      _loading = false;
      debugPrint('Ads: interstitial load threw $e');
    }
  }

  /// Shows at most once every three minutes, and only after the user has
  /// already done something worth a break.
  static Future<void> maybeShow() async {
    if (Billing.isPro.value || !FullscreenAds.canShow) return;
    final now = DateTime.now();
    if (_lastShown != null &&
        now.difference(_lastShown!) < const Duration(minutes: 3)) {
      return;
    }
    final ad = _ad;
    if (ad == null) {
      await preload();
      return;
    }
    _ad = null;
    _lastShown = now;
    _shown++;
    FullscreenAds.markShowing('interstitial');
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        FullscreenAds.markDismissed('interstitial');
        preload();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        FullscreenAds.markDismissed('interstitial');
        preload();
      },
    );
    await ad.show();
  }
}
