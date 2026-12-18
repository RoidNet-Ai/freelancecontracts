import 'package:flutter/foundation.dart';

/// Shared manners for every full-screen format (interstitial, app-open,
/// rewarded): never two at once, never back to back, and never on top
/// of the paywall or onboarding.
class FullscreenAds {
  FullscreenAds._();

  static bool _showing = false;
  static DateTime? _lastDismissed;

  /// Set while the paywall or onboarding is on screen.
  static bool blocked = false;

  static bool get isShowing => _showing;

  /// At least 30 seconds between one full-screen ad closing and the
  /// next one opening.
  static bool get cooledDown {
    final last = _lastDismissed;
    if (last == null) return true;
    return DateTime.now().difference(last) >= const Duration(seconds: 30);
  }

  static bool get canShow => !_showing && !blocked && cooledDown;

  static void markShowing(String format) {
    _showing = true;
    debugPrint('Ads: $format showing');
  }

  static void markDismissed(String format) {
    _showing = false;
    _lastDismissed = DateTime.now();
    debugPrint('Ads: $format dismissed');
  }
}
