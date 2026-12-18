import 'dart:math' as math;

/// The free slice, one rule for every library in the app.
///
/// 35% of each section (group), rounded up so a small section still gives
/// at least 35%, capped at 100 open items per section. The first items of
/// each group in list order are the free ones, so the free set is stable
/// and visible: a user can count it on screen.
///
/// With the current content that is:
/// - contracts: project 4/11, ongoing 3/8, special 3/8 = 10/27
/// - clauses: 4/11, 4/9, 4/9, 3/6, 3/6, 4/9, 2/5, 3/8 = 27/63
/// - letters: money 5/14, scope 3/7, relationships 4/11 = 12/32
/// Tools, the checklist and the late-payment ladder stay free for
/// everyone: they are small utilities, and the paywall does not claim
/// otherwise.
class FreeTier {
  FreeTier._();

  static const double fraction = 0.35;
  static const int capPerSection = 100;

  /// How many items of a section of [sectionSize] are free.
  static int freeCount(int sectionSize) {
    if (sectionSize <= 0) return 0;
    return math.min(capPerSection, (sectionSize * fraction).ceil());
  }

  /// The free ids of one section, given its ids in display order.
  static Set<String> freeIds(List<String> sectionIdsInOrder) =>
      sectionIdsInOrder.take(freeCount(sectionIdsInOrder.length)).toSet();

  /// Free ids across sections: [sections] maps a group id to the ids in
  /// that group, in display order.
  static Set<String> freeIdsBySection(Map<String, List<String>> sections) => {
        for (final ids in sections.values) ...freeIds(ids),
      };

  /// Groups [items] by [groupOf] keeping display order inside each group.
  static Map<String, List<String>> sectionsOf<T>(
    List<T> items,
    String Function(T) idOf,
    String Function(T) groupOf,
  ) {
    final out = <String, List<String>>{};
    for (final item in items) {
      out.putIfAbsent(groupOf(item), () => []).add(idOf(item));
    }
    return out;
  }
}
