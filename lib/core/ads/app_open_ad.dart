import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../billing.dart';
import 'ad_config.dart';
import 'ads_init.dart';
import 'fullscreen_ads.dart';

/// App-open ad: only when the user comes back from the background after
/// at least 15 seconds away, never on cold launch, never over the
/// paywall, and an ad older than 4 hours is thrown away (Google rule).
class AppOpenAds {
  AppOpenAds._();

  static AppOpenAd? _ad;
  static DateTime? _loadedAt;
  static bool _loading = false;
  static DateTime? _backgroundedAt;
  static DateTime? _lastShown;

  static Future<void> preload() async {
    if (!AdConfig.appOpenConfigured || Billing.isPro.value) return;
    if (_ad != null || _loading) return;
    _loading = true;
    await AdsInit.whenReady();
    if (!AdsInit.adsReady.value || Billing.isPro.value) {
      _loading = false;
      return;
    }
    try {
      await AppOpenAd.load(
        adUnitId: AdConfig.appOpenUnitId,
        request: const AdRequest(nonPersonalizedAds: true),
        adLoadCallback: AppOpenAdLoadCallback(
          onAdLoaded: (ad) {
            _ad = ad;
            _loadedAt = DateTime.now();
            _loading = false;
            debugPrint('Ads: app-open loaded');
          },
          onAdFailedToLoad: (error) {
            _ad = null;
            _loading = false;
            debugPrint('Ads: app-open load failed ${error.code}');
          },
        ),
      );
    } catch (e) {
      _loading = false;
      debugPrint('Ads: app-open load threw $e');
    }
  }

  static void onBackground() {
    _backgroundedAt = DateTime.now();
  }

  /// Called when the app returns to the foreground.
  static Future<void> onForeground() async {
    final away = _backgroundedAt;
    _backgroundedAt = null;
    if (away == null) return; // cold launch: never show
    if (DateTime.now().difference(away) < const Duration(seconds: 15)) {
      return; // a quick switch (keyboard, permission sheet) is not a break
    }
    if (Billing.isPro.value || !FullscreenAds.canShow) return;
    if (_lastShown != null &&
        DateTime.now().difference(_lastShown!) <
            const Duration(minutes: 3)) {
      return;
    }
    var ad = _ad;
    if (ad != null &&
        _loadedAt != null &&
        DateTime.now().difference(_loadedAt!) > const Duration(hours: 4)) {
      ad.dispose();
      _ad = null;
      ad = null;
    }
    if (ad == null) {
      await preload();
      return;
    }
    _ad = null;
    _lastShown = DateTime.now();
    FullscreenAds.markShowing('app-open');
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        FullscreenAds.markDismissed('app-open');
        preload();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        FullscreenAds.markDismissed('app-open');
        preload();
      },
    );
    await ad.show();
  }
}
