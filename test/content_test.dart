import 'package:flutter_test/flutter_test.dart';
import 'package:freelancecontracts/content/clauses.dart';
import 'package:freelancecontracts/content/letter_fill.dart';
import 'package:freelancecontracts/content/ladder.dart';
import 'package:freelancecontracts/content/letters.dart';
import 'package:freelancecontracts/content/templates.dart';
import 'package:freelancecontracts/models.dart';

void main() {
  letterBlankTests();
  test('every template is complete in both languages', () {
    expect(templates.length, greaterThanOrEqualTo(24));
    final ids = <String>{};
    for (final t in templates) {
      expect(ids.add(t.id), isTrue, reason: 'duplicate id ${t.id}');
      expect(t.titleEn.trim(), isNotEmpty);
      expect(t.titleAr.trim(), isNotEmpty);
      expect(t.summaryEn.trim().length, greaterThan(20));
      expect(t.summaryAr.trim().length, greaterThan(20));
      // A change order is deliberately one page; every other contract is a
      // full agreement and has to be long enough to actually cover the work.
      final minEn = const {'change-order', 'quote-acceptance', 'statement-of-work'}.contains(t.id) ? 900 : 1200;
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
    expect(clauses.length, greaterThanOrEqualTo(56));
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

  test('the late-payment ladder runs in order and says what to say', () {
    expect(paymentLadder.length, greaterThanOrEqualTo(10));
    final ids = <String>{};
    for (final step in paymentLadder) {
      expect(ids.add(step.id), isTrue, reason: 'duplicate ${step.id}');
      expect(step.whenAr.trim(), isNotEmpty, reason: step.id);
      expect(step.bodyEn.trim().length, greaterThan(60), reason: step.id);
      expect(step.bodyAr.trim().length, greaterThan(45), reason: step.id);
      expect(step.wordsEn.trim(), isNotEmpty, reason: step.id);
      expect(step.wordsAr.trim(), isNotEmpty, reason: step.id);
    }
  });

  test('no Arabic text carries Latin words or Arabic-Indic digits', () {
    const allowed = ['CSV', 'PDF', 'VAT', 'IP', 'NDA', 'Pro', 'SaaS', 'API', 'WCAG', 'AA'];
    final latin = RegExp(r'[A-Za-z]{2,}');
    final arabic = RegExp(r'[\u0600-\u06FF]');
    final digits = RegExp(r'[\u0660-\u0669\u06F0-\u06F9]');
    final offenders = <String>[];
    void check(String where, String text) {
      if (!arabic.hasMatch(text)) return;
      // Template tokens and bracketed blanks are placeholders, not prose.
      var probe = text
          .replaceAll(RegExp(r'\{\{[^}]*\}\}'), '')
          .replaceAll(RegExp(r'\[[^\]]*\]'), '');
      for (final token in allowed) {
        probe = probe.replaceAll(token, '');
      }
      if (latin.hasMatch(probe) || digits.hasMatch(probe)) {
        offenders.add('$where: $text');
      }
    }

    for (final c in clauses) {
      check(c.id, c.plainAr);
      check(c.id, c.textAr);
    }
    for (final l in letters) {
      check(l.id, l.bodyAr);
    }
    for (final step in paymentLadder) {
      check(step.id, step.bodyAr);
      check(step.id, step.wordsAr);
    }
    expect(offenders, isEmpty, reason: offenders.join('\n'));
  });
}

void letterBlankTests() {
  test('no letter shows a raw placeholder, in either language', () {
    for (final key in lettersPlaceholders()) {
      expect(letterBlanks.containsKey(key), isTrue, reason: 'no name for {{$key}}');
    }
    for (final l in letters) {
      for (final isAr in [false, true]) {
        final shown = letterText(l.body(isAr), isAr) + letterText(l.subject(isAr), isAr);
        expect(shown.contains('{{'), isFalse, reason: l.id);
      }
    }
  });
}
