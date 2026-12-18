import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;

import 'iap_config.dart';
import 'store.dart';

/// Pro entitlement state, fail-closed.
///
/// The gate is `!isPro`, always. It is never conditioned on RevenueCat being
/// configured: if the SDK key is missing or init fails, free content stays
/// open and paid content stays locked, while a cached entitlement still
/// unlocks a subscriber who is offline.
class Billing {
  Billing._();

  static final ValueNotifier<bool> isPro = ValueNotifier<bool>(false);
  static bool configured = false;
  static String? lastError;

  static bool get gating => !isPro.value;

  // The free slice itself lives in FreeTier (35% per section, cap 100);
  // this class only answers whether the user is Pro.

  static Future<void> start(Store store) async {
    isPro.value = store.cachedPro;
    final key = defaultTargetPlatform == TargetPlatform.iOS
        ? IapConfig.revenueCatApiKeyIos
        : IapConfig.revenueCatApiKeyAndroid;
    configured = key.isNotEmpty && !kIsWeb;
    if (!configured) {
      debugPrint('Billing: unconfigured (no SDK key), gate stays closed');
      return;
    }
    try {
      await Purchases.configure(PurchasesConfiguration(key));
      final info = await Purchases.getCustomerInfo();
      await _apply(store, info);
      debugPrint('Billing: ready pro=${isPro.value}');
    } catch (e) {
      lastError = '$e';
      debugPrint('Billing: init failed, cached pro=${isPro.value}');
    }
  }

  static Future<void> _apply(Store store, CustomerInfo info) async {
    final active =
        info.entitlements.all[IapConfig.entitlementId]?.isActive ?? false;
    isPro.value = active;
    await store.setCachedPro(active);
  }

  /// The packages this app sells, in the order the paywall shows them.
  /// Empty when billing is unconfigured or the store has nothing yet; the
  /// paywall then says so instead of inventing a price.
  /// Test hook: the packages a widget test walks the paywall with, so the
  /// sheet can be rendered without a store. Null in every real run.
  @visibleForTesting
  static List<Package>? debugPackages;

  static Future<List<Package>> packages() =>
      _packagesFor(IapConfig.defaultOfferingId, IapConfig.productIds);

  /// The discount packages for the downsell page. Empty until the
  /// discount products exist in the stores and RevenueCat.
  static Future<List<Package>> discountPackages() => _packagesFor(
      IapConfig.discountOfferingId, IapConfig.discountProductIds);

  static Future<List<Package>> _packagesFor(
      String offeringId, List<String> productIds) async {
    if (debugPackages != null) {
      return [
        for (final id in productIds)
          for (final p in debugPackages!)
            if (_matches(p, id)) p,
      ];
    }
    if (!configured) return const [];
    try {
      final offerings = await Purchases.getOfferings();
      // Prefer the named offering, but accept the products wherever
      // RevenueCat put them so a dashboard tidy-up cannot empty the
      // paywall.
      final pools = <List<Package>>[
        offerings.getOffering(offeringId)?.availablePackages ??
            const <Package>[],
        if (offeringId == IapConfig.defaultOfferingId)
          offerings.current?.availablePackages ?? const <Package>[],
        for (final offering in offerings.all.values)
          offering.availablePackages,
      ];
      final out = <Package>[];
      for (final id in productIds) {
        for (final pool in pools) {
          Package? hit;
          for (final p in pool) {
            if (_matches(p, id)) {
              hit = p;
              break;
            }
          }
          if (hit != null) {
            out.add(hit);
            break;
          }
        }
      }
      return out;
    } catch (e) {
      lastError = '$e';
      return const [];
    }
  }

  static bool _matches(Package package, String id) {
    final storeId = package.storeProduct.identifier;
    return storeId == id ||
        storeId.startsWith('$id:') ||
        storeId.endsWith('.$id');
  }

  /// Buys [package]. A user who backs out of the store sheet is
  /// [PurchaseOutcome.cancelled], not an error: the paywall stays quiet
  /// instead of claiming purchases are unavailable.
  static Future<PurchaseOutcome> purchase(
      Store store, Package package) async {
    if (!configured) return PurchaseOutcome.unavailable;
    try {
      final result = await Purchases.purchase(PurchaseParams.package(package));
      await _apply(store, result.customerInfo);
      return isPro.value
          ? PurchaseOutcome.bought
          : PurchaseOutcome.unavailable;
    } catch (e) {
      lastError = '$e';
      final text = '$e'.toLowerCase();
      if (text.contains('cancel')) return PurchaseOutcome.cancelled;
      return PurchaseOutcome.unavailable;
    }
  }

  static Future<bool> restore(Store store) async {
    if (!configured) return isPro.value;
    try {
      final info = await Purchases.restorePurchases();
      await _apply(store, info);
      return isPro.value;
    } catch (e) {
      lastError = '$e';
      return false;
    }
  }
}


/// How a purchase attempt ended, in words the paywall can act on.
enum PurchaseOutcome { bought, cancelled, unavailable }
