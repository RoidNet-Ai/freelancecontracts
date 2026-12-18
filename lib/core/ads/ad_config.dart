import 'package:flutter/foundation.dart';

/// The AdMob identifiers this app is wired to.
///
/// The built-in values stay empty until the AdMob record for this app
/// exists; CI can inject the real ids with --dart-define (see the
/// workflows) so no code change is needed when they are created. An id
/// that is missing, malformed or Google's test publisher turns that
/// format off rather than shipping a build that looks wired and earns
/// nothing. Each format is judged on its own: one missing unit never
/// disables the others.
class AdConfig {
  AdConfig._();

  static const String testPublisher = 'ca-app-pub-3940256099942544';

  static const String _androidAppIdBuiltIn = '';
  static const String _iosAppIdBuiltIn = '';
  static const String _androidBannerBuiltIn = '';
  static const String _iosBannerBuiltIn = '';
  static const String _androidInterstitialBuiltIn = '';
  static const String _iosInterstitialBuiltIn = '';
  static const String _androidAppOpenBuiltIn = '';
  static const String _iosAppOpenBuiltIn = '';
  static const String _androidNativeBuiltIn = '';
  static const String _iosNativeBuiltIn = '';
  static const String _androidRewardedBuiltIn = '';
  static const String _iosRewardedBuiltIn = '';

  static String _pick(String define, String builtIn) =>
      define.isEmpty ? builtIn : define;

  static String get androidAppId => _pick(
      const String.fromEnvironment('ADMOB_APP_ID_ANDROID'),
      _androidAppIdBuiltIn);
  static String get iosAppId => _pick(
      const String.fromEnvironment('ADMOB_APP_ID_IOS'), _iosAppIdBuiltIn);
  static String get androidBannerUnitId => _pick(
      const String.fromEnvironment('ADMOB_BANNER_ANDROID'),
      _androidBannerBuiltIn);
  static String get iosBannerUnitId => _pick(
      const String.fromEnvironment('ADMOB_BANNER_IOS'), _iosBannerBuiltIn);
  static String get androidInterstitialUnitId => _pick(
      const String.fromEnvironment('ADMOB_INTERSTITIAL_ANDROID'),
      _androidInterstitialBuiltIn);
  static String get iosInterstitialUnitId => _pick(
      const String.fromEnvironment('ADMOB_INTERSTITIAL_IOS'),
      _iosInterstitialBuiltIn);
  static String get androidAppOpenUnitId => _pick(
      const String.fromEnvironment('ADMOB_APPOPEN_ANDROID'),
      _androidAppOpenBuiltIn);
  static String get iosAppOpenUnitId => _pick(
      const String.fromEnvironment('ADMOB_APPOPEN_IOS'),
      _iosAppOpenBuiltIn);
  static String get androidNativeUnitId => _pick(
      const String.fromEnvironment('ADMOB_NATIVE_ANDROID'),
      _androidNativeBuiltIn);
  static String get iosNativeUnitId => _pick(
      const String.fromEnvironment('ADMOB_NATIVE_IOS'), _iosNativeBuiltIn);
  static String get androidRewardedUnitId => _pick(
      const String.fromEnvironment('ADMOB_REWARDED_ANDROID'),
      _androidRewardedBuiltIn);
  static String get iosRewardedUnitId => _pick(
      const String.fromEnvironment('ADMOB_REWARDED_IOS'),
      _iosRewardedBuiltIn);

  /// Capture builds run with ads off: a store screenshot may not carry an ad.
  static const bool captureMode = bool.fromEnvironment('CAPTURE_MODE');

  static bool get isIos => defaultTargetPlatform == TargetPlatform.iOS;

  static String get appId => isIos ? iosAppId : androidAppId;
  static String get bannerUnitId => isIos ? iosBannerUnitId : androidBannerUnitId;
  static String get interstitialUnitId =>
      isIos ? iosInterstitialUnitId : androidInterstitialUnitId;
  static String get appOpenUnitId =>
      isIos ? iosAppOpenUnitId : androidAppOpenUnitId;
  static String get nativeUnitId => isIos ? iosNativeUnitId : androidNativeUnitId;
  static String get rewardedUnitId =>
      isIos ? iosRewardedUnitId : androidRewardedUnitId;

  /// Ads can run at all on this platform: a real app id is present.
  static bool get isConfigured => !captureMode && isReal(appId);

  static bool get bannerConfigured => isConfigured && isReal(bannerUnitId);
  static bool get interstitialConfigured =>
      isConfigured && isReal(interstitialUnitId);
  static bool get appOpenConfigured => isConfigured && isReal(appOpenUnitId);
  static bool get nativeConfigured => isConfigured && isReal(nativeUnitId);
  static bool get rewardedConfigured =>
      isConfigured && isReal(rewardedUnitId);

  static final RegExp _shape = RegExp(r'^ca-app-pub-\d{16}[~/]\d+$');

  static bool isReal(String id) =>
      _shape.hasMatch(id) && !id.startsWith(testPublisher);
}
