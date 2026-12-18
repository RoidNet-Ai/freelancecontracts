/// What the stores sell. The identifiers exist here so the paywall, the
/// store listings and RevenueCat cannot drift apart; the SDK keys are empty
/// until the RevenueCat project for this app exists, so billing stays
/// unconfigured and the gate fails closed.
class IapConfig {
  IapConfig._();

  static const String entitlementId = 'pro';
  static const String defaultOfferingId = 'default';

  /// One product set, decided per app: a freelancer buys this once and
  /// keeps it, so there is a lifetime unlock beside the yearly plan. No
  /// weekly plan: contract paperwork is not a weekly habit.
  /// Fleet naming: `pro_<period>` on Google Play, and the same id behind the
  /// bundle prefix on the App Store. Billing matches either shape.
  static const String yearly = 'pro_yearly';
  static const String lifetime = 'pro_lifetime';

  static const List<String> productIds = [yearly, lifetime];

  /// The downsell shown when the first paywall is closed. These are real
  /// store products with their own prices, matched in Play, App Store
  /// Connect and RevenueCat (offering [discountOfferingId]); until they
  /// exist in the stores the discount page says so instead of inventing
  /// a price.
  static const String yearlyDiscount = 'pro_yearly_discount';
  static const String lifetimeDiscount = 'pro_lifetime_discount';
  static const String discountOfferingId = 'discount';
  static const List<String> discountProductIds = [
    yearlyDiscount,
    lifetimeDiscount,
  ];

  /// This app's own RevenueCat project (RoidNet, read 2026-12-17). A public
  /// SDK key is made to ship inside the app: it can only read this project's
  /// offerings, never the account. A build needs no extra input, and an empty
  /// `--dart-define` falls back here instead of blanking the key.
  static const String _androidDefine = String.fromEnvironment('RC_ANDROID_KEY');
  static const String _iosDefine = String.fromEnvironment('RC_IOS_KEY');
  static const String _androidBuiltIn = 'goog_LhzXObJdVHRTsynylOyqprENwER';
  static const String _iosBuiltIn = 'appl_YSHXzPOtAYxlwfSZwgJrqYtnKjy';

  static const String revenueCatApiKeyAndroid =
      _androidDefine == '' ? _androidBuiltIn : _androidDefine;
  static const String revenueCatApiKeyIos =
      _iosDefine == '' ? _iosBuiltIn : _iosDefine;
}
