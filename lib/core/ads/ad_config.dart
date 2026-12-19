import 'package:flutter/foundation.dart';

/// The AdMob identifiers this app is wired to.
///
/// Built-in values are this app's real AdMob ids (read live from the
/// AdMob API 2026-12-18; public identifiers, not secrets), so every
/// build carries them with no CI input. CI may still override with
/// --dart-define (see the workflows). An id
/// that is missing, malformed or Google's test publisher turns that
/// format off rather than shipping a build that looks wired and earns
/// nothing. Each format is judged on its own: one missing unit never
/// disables the others.
class AdConfig {
  AdConfig._();

  static const String testPublisher = 'ca-app-pub-3940256099942544';

  static const String _androidAppIdBuiltIn =
      'ca-app-pub-1953373847953177~1178112922';
  static const String _iosAppIdBuiltIn =
      'ca-app-pub-1953373847953177~3672414322';
  static const String _androidBannerBuiltIn =
      'ca-app-pub-1953373847953177/7611659339';
  static const String _iosBannerBuiltIn =
      'ca-app-pub-1953373847953177/7116835311';
  static const String _androidInterstitialBuiltIn =
      'ca-app-pub-1953373847953177/7381714140';
  static const String _iosInterstitialBuiltIn =
      'ca-app-pub-1953373847953177/1265742830';
  static const String _androidAppOpenBuiltIn =
      'ca-app-pub-1953373847953177/3891906173';
  static const String _iosAppOpenBuiltIn =
      'ca-app-pub-1953373847953177/7448007802';
  static const String _androidNativeBuiltIn =
      'ca-app-pub-1953373847953177/6518069518';
  static const String _iosNativeBuiltIn =
      'ca-app-pub-1953373847953177/3899790822';
  static const String _androidRewardedBuiltIn =
      'ca-app-pub-1953373847953177/6047296227';
  static const String _iosRewardedBuiltIn =
      'ca-app-pub-1953373847953177/7168806202';

  static String _pick(String define, String builtIn) =>
      define.isEmpty ? builtIn : define;

  static String get androidAppId => _pick(
    const String.fromEnvironment('ADMOB_APP_ID_ANDROID'),
    _androidAppIdBuiltIn,
  );
  static String get iosAppId =>
      _pick(const String.fromEnvironment('ADMOB_APP_ID_IOS'), _iosAppIdBuiltIn);
  static String get androidBannerUnitId => _pick(
    const String.fromEnvironment('ADMOB_BANNER_ANDROID'),
    _androidBannerBuiltIn,
  );
  static String get iosBannerUnitId => _pick(
    const String.fromEnvironment('ADMOB_BANNER_IOS'),
    _iosBannerBuiltIn,
  );
  static String get androidInterstitialUnitId => _pick(
    const String.fromEnvironment('ADMOB_INTERSTITIAL_ANDROID'),
    _androidInterstitialBuiltIn,
  );
  static String get iosInterstitialUnitId => _pick(
    const String.fromEnvironment('ADMOB_INTERSTITIAL_IOS'),
    _iosInterstitialBuiltIn,
  );

  /// App-open reads the canonical ADMOB_APP_OPEN_* name first and the older
  /// ADMOB_APPOPEN_* spelling second, so a value under either name is honoured.
  static String _pickOpen(String now, String legacy, String builtIn) =>
      now.isNotEmpty ? now : (legacy.isNotEmpty ? legacy : builtIn);

  static String get androidAppOpenUnitId => _pickOpen(
    const String.fromEnvironment('ADMOB_APP_OPEN_ANDROID'),
    const String.fromEnvironment('ADMOB_APPOPEN_ANDROID'),
    _androidAppOpenBuiltIn,
  );
  static String get iosAppOpenUnitId => _pickOpen(
    const String.fromEnvironment('ADMOB_APP_OPEN_IOS'),
    const String.fromEnvironment('ADMOB_APPOPEN_IOS'),
    _iosAppOpenBuiltIn,
  );
  static String get androidNativeUnitId => _pick(
    const String.fromEnvironment('ADMOB_NATIVE_ANDROID'),
    _androidNativeBuiltIn,
  );
  static String get iosNativeUnitId => _pick(
    const String.fromEnvironment('ADMOB_NATIVE_IOS'),
    _iosNativeBuiltIn,
  );
  static String get androidRewardedUnitId => _pick(
    const String.fromEnvironment('ADMOB_REWARDED_ANDROID'),
    _androidRewardedBuiltIn,
  );
  static String get iosRewardedUnitId => _pick(
    const String.fromEnvironment('ADMOB_REWARDED_IOS'),
    _iosRewardedBuiltIn,
  );

  /// Capture builds run with ads off: a store screenshot may not carry an ad.
  static const bool captureMode =
      bool.fromEnvironment('CAPTURE_MODE') && !kReleaseMode;

  static bool get isIos => defaultTargetPlatform == TargetPlatform.iOS;

  static String get appId => isIos ? iosAppId : androidAppId;
  static String get bannerUnitId =>
      isIos ? iosBannerUnitId : androidBannerUnitId;
  static String get interstitialUnitId =>
      isIos ? iosInterstitialUnitId : androidInterstitialUnitId;
  static String get appOpenUnitId =>
      isIos ? iosAppOpenUnitId : androidAppOpenUnitId;
  static String get nativeUnitId =>
      isIos ? iosNativeUnitId : androidNativeUnitId;
  static String get rewardedUnitId =>
      isIos ? iosRewardedUnitId : androidRewardedUnitId;

  /// Ads can run at all on this platform: a real app id is present.
  static bool get isConfigured => !captureMode && isReal(appId);

  static bool get bannerConfigured => isConfigured && isReal(bannerUnitId);
  static bool get interstitialConfigured =>
      isConfigured && isReal(interstitialUnitId);
  static bool get appOpenConfigured => isConfigured && isReal(appOpenUnitId);
  static bool get nativeConfigured => isConfigured && isReal(nativeUnitId);
  static bool get rewardedConfigured => isConfigured && isReal(rewardedUnitId);

  static final RegExp _shape = RegExp(r'^ca-app-pub-\d{16}[~/]\d+$');

  static bool isReal(String id) =>
      _shape.hasMatch(id) && !id.startsWith(testPublisher);
}
