import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../billing.dart';
import 'ad_config.dart';
import 'ads_init.dart';
import 'fullscreen_ads.dart';

/// Rewarded ad: the user chooses to watch, and only a genuine reward
/// callback unlocks the one item they picked (one contract, clause or
/// letter, kept on this device). Closing early unlocks nothing.
class Rewarded {
  Rewarded._();

  static RewardedAd? _ad;
  static bool _loading = false;

  static bool get isReady => _ad != null;
  static bool get isConfigured => AdConfig.rewardedConfigured;

  static Future<void> preload() async {
    if (!AdConfig.rewardedConfigured || Billing.isPro.value) return;
    if (_ad != null || _loading) return;
    _loading = true;
    await AdsInit.whenReady();
    if (!AdsInit.adsReady.value || Billing.isPro.value) {
      _loading = false;
      return;
    }
    try {
      await RewardedAd.load(
        adUnitId: AdConfig.rewardedUnitId,
        request: const AdRequest(nonPersonalizedAds: true),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            _ad = ad;
            _loading = false;
            debugPrint('Ads: rewarded loaded');
          },
          onAdFailedToLoad: (error) {
            _ad = null;
            _loading = false;
            debugPrint('Ads: rewarded load failed ${error.code}');
          },
        ),
      );
    } catch (e) {
      _loading = false;
      debugPrint('Ads: rewarded load threw $e');
    }
  }

  /// Shows the ad and returns true only when the reward was earned.
  static Future<bool> show() async {
    if (Billing.isPro.value) return true;
    if (!AdConfig.rewardedConfigured || FullscreenAds.isShowing) {
      return false;
    }
    var ad = _ad;
    if (ad == null) {
      await preload();
      ad = _ad;
      if (ad == null) return false;
    }
    _ad = null;
    var earned = false;
    // show() completes when the ad appears, not when it closes, so the
    // reward answer waits for the dismissal callback.
    final closed = Completer<void>();
    FullscreenAds.markShowing('rewarded');
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        FullscreenAds.markDismissed('rewarded');
        preload();
        if (!closed.isCompleted) closed.complete();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        FullscreenAds.markDismissed('rewarded');
        preload();
        if (!closed.isCompleted) closed.complete();
      },
    );
    await ad.show(
      onUserEarnedReward: (ad, reward) {
        earned = true;
        debugPrint('Ads: rewarded earned ${reward.amount} ${reward.type}');
      },
    );
    await closed.future;
    return earned;
  }
}
