import 'package:flutter_test/flutter_test.dart';
import 'package:freelancecontracts/content/clauses.dart';
import 'package:freelancecontracts/content/letters.dart';
import 'package:freelancecontracts/content/templates.dart';
import 'package:freelancecontracts/core/access.dart';
import 'package:freelancecontracts/core/free_tier.dart';

void main() {
  test('35% per section, rounded up, capped at 100', () {
    expect(FreeTier.freeCount(0), 0);
    expect(FreeTier.freeCount(5), 2);
    expect(FreeTier.freeCount(8), 3);
    expect(FreeTier.freeCount(11), 4);
    expect(FreeTier.freeCount(100), 35);
    expect(FreeTier.freeCount(1000), 100);
  });

  test('the free slice is 35% of every group in the real content', () {
    // Contracts: project 4/11, ongoing 3/8, special 3/8.
    expect(Access.freeTemplateIds.length, 10);
    expect(templates.length, 27);
    // Clauses: 4/11, 4/9, 4/9, 3/6, 3/6, 4/9, 2/5, 3/8.
    expect(Access.freeClauseIds.length, 27);
    expect(clauses.length, 63);
    // Letters: money 5/14, scope 3/7, relationships 4/11.
    expect(Access.freeLetterIds.length, 12);
    expect(letters.length, 32);
  });

  test('every group contributes free items, none is fully locked', () {
    void check<T>(List<T> items, String Function(T) id, String Function(T) g,
        Set<String> free) {
      final sections = FreeTier.sectionsOf(items, id, g);
      for (final entry in sections.entries) {
        final open = entry.value.where(free.contains).length;
        expect(open, FreeTier.freeCount(entry.value.length),
            reason: entry.key);
        expect(open, greaterThan(0), reason: entry.key);
      }
    }

    check(templates, (t) => t.id, (t) => t.groupId, Access.freeTemplateIds);
    check(clauses, (c) => c.id, (c) => c.groupId, Access.freeClauseIds);
    check(letters, (l) => l.id, (l) => l.groupId, Access.freeLetterIds);
  });
}
