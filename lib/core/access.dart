import '../content/clauses.dart';
import '../content/letters.dart';
import '../content/templates.dart';
import 'billing.dart';
import 'free_tier.dart';
import 'store.dart';

/// Who may open what, in one place so every screen answers the same.
///
/// An item is open when the user is Pro, when it is inside the free
/// 35%-per-section slice, or when a rewarded ad already opened that
/// exact item on this device. Everything else is locked, including
/// when billing or ads fail: fail-closed, never fail-open.
class Access {
  Access._();

  static final Set<String> freeTemplateIds = FreeTier.freeIdsBySection(
    FreeTier.sectionsOf(templates, (t) => t.id, (t) => t.groupId),
  );
  static final Set<String> freeClauseIds = FreeTier.freeIdsBySection(
    FreeTier.sectionsOf(clauses, (c) => c.id, (c) => c.groupId),
  );
  static final Set<String> freeLetterIds = FreeTier.freeIdsBySection(
    FreeTier.sectionsOf(letters, (l) => l.id, (l) => l.groupId),
  );

  static bool templateLocked(Store store, String id) =>
      !Billing.isPro.value &&
      !freeTemplateIds.contains(id) &&
      !store.isRewardedUnlocked(id);

  static bool clauseLocked(Store store, String id) =>
      !Billing.isPro.value &&
      !freeClauseIds.contains(id) &&
      !store.isRewardedUnlocked(id);

  static bool letterLocked(Store store, String id) =>
      !Billing.isPro.value &&
      !freeLetterIds.contains(id) &&
      !store.isRewardedUnlocked(id);
}
