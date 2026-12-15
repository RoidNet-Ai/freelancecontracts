import 'package:flutter_test/flutter_test.dart';
import 'package:freelancecontracts/content/clauses.dart';
import 'package:freelancecontracts/content/letters.dart';
import 'package:freelancecontracts/content/templates.dart';
import 'package:freelancecontracts/models.dart';

void main() {
  test('every template is complete in both languages', () {
    expect(templates.length, greaterThanOrEqualTo(10));
    final ids = <String>{};
    for (final t in templates) {
      expect(ids.add(t.id), isTrue, reason: 'duplicate id ${t.id}');
      expect(t.titleEn.trim(), isNotEmpty);
      expect(t.titleAr.trim(), isNotEmpty);
      expect(t.summaryEn.trim().length, greaterThan(20));
      expect(t.summaryAr.trim().length, greaterThan(20));
      // A change order is deliberately one page; every other contract is a
      // full agreement and has to be long enough to actually cover the work.
      final minEn = t.id == 'change-order' ? 900 : 1200;
      expect(t.bodyEn.trim().length, greaterThan(minEn), reason: t.id);
      expect(t.bodyAr.trim().length, greaterThan(800), reason: t.id);
      expect(RegExp(r'^\d+\.', multiLine: true).hasMatch(t.bodyEn), isTrue,
          reason: t.id);
    }
  });

  test('every placeholder a template uses has a field and a label', () {
    final known = allFields.map((f) => f.key).toSet();
    for (final t in templates) {
      for (final key in t.placeholders) {
        expect(known.contains(key), isTrue,
            reason: '${t.id} uses {{$key}} with no field');
      }
    }
  });

  test('every template mentions both parties', () {
    for (final t in templates) {
      expect(t.placeholders, contains('freelancer'), reason: t.id);
      expect(t.placeholders, contains('client'), reason: t.id);
    }
  });

  test('clauses are complete and grouped', () {
    expect(clauses.length, greaterThanOrEqualTo(25));
    final ids = <String>{};
    for (final c in clauses) {
      expect(ids.add(c.id), isTrue, reason: 'duplicate ${c.id}');
      expect(c.titleAr.trim(), isNotEmpty, reason: c.id);
      expect(c.plainEn.trim().length, greaterThan(40), reason: c.id);
      expect(c.plainAr.trim().length, greaterThan(30), reason: c.id);
      expect(c.useEn.trim(), isNotEmpty, reason: c.id);
      expect(c.textEn.trim().length, greaterThan(60), reason: c.id);
      expect(c.textAr.trim().length, greaterThan(50), reason: c.id);
    }
  });

  test('letters carry a subject, a moment and a body', () {
    expect(letters.length, greaterThanOrEqualTo(12));
    final ids = <String>{};
    for (final l in letters) {
      expect(ids.add(l.id), isTrue, reason: 'duplicate ${l.id}');
      expect(l.whenEn.trim(), isNotEmpty, reason: l.id);
      expect(l.whenAr.trim(), isNotEmpty, reason: l.id);
      expect(l.subjectEn.trim(), isNotEmpty, reason: l.id);
      expect(l.subjectAr.trim(), isNotEmpty, reason: l.id);
      expect(l.bodyEn.trim().length, greaterThan(200), reason: l.id);
      expect(l.bodyAr.trim().length, greaterThan(150), reason: l.id);
    }
  });
}
