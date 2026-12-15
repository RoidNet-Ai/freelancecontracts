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
  static const String yearly = 'com.roidnet.freelancecontracts.pro.yearly';
  static const String lifetime = 'com.roidnet.freelancecontracts.pro.lifetime';

  static const List<String> productIds = [yearly, lifetime];

  static const String revenueCatApiKeyAndroid = '';
  static const String revenueCatApiKeyIos = '';
}
