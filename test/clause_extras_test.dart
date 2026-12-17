import 'package:flutter_test/flutter_test.dart';
import 'package:freelancecontracts/content/clause_examples.dart';
import 'package:freelancecontracts/content/clause_extras.dart';
import 'package:freelancecontracts/content/clauses.dart';

void main() {
  test('every clause has a pushback and a reply', () {
    for (final c in clauses) {
      final pair = clausePushbacks[c.id];
      expect(pair, isNotNull, reason: 'missing pushback: ${c.id}');
      expect(pair!.length, 2, reason: c.id);
      expect(pair[0].trim().length, greaterThan(40), reason: c.id);
      expect(pair[1].trim().length, greaterThan(30), reason: c.id);
    }
    expect(clausePushbacks.length, clauses.length);
  });

  test('the pushback replies are Arabic in Arabic', () {
    final latin = RegExp(r'[A-Za-z]{2,}');
    final arabic = RegExp(r'[\u0600-\u06FF]');
    final digits = RegExp(r'[\u0660-\u0669\u06F0-\u06F9]');
    final offenders = <String>[];
    for (final entry in clausePushbacks.entries) {
      final text = entry.value[1];
      expect(arabic.hasMatch(text), isTrue, reason: entry.key);
      final probe = text
          .replaceAll('VAT', '')
          .replaceAll('IP', '')
          .replaceAll('WCAG', '')
          .replaceAll('AA', '')
          .replaceAll('PDF', '');
      if (latin.hasMatch(probe) || digits.hasMatch(probe)) {
        offenders.add('${entry.key}: $text');
      }
    }
    expect(offenders, isEmpty, reason: offenders.join('\n'));
  });

  test('every clause has a worked example and a risk, in both languages', () {
    final latin = RegExp(r'[A-Za-z]{2,}');
    final digits = RegExp(r'[\u0660-\u0669\u06F0-\u06F9]');
    for (final c in clauses) {
      final e = clauseExamples[c.id];
      expect(e, isNotNull, reason: 'missing example: ${c.id}');
      expect(e!.length, 4, reason: c.id);
      for (final text in e) {
        expect(text.trim().length, greaterThan(25), reason: c.id);
      }
      for (final ar in [e[1], e[3]]) {
        // Standard names and acronyms stay Latin in every locale, per the
        // store-art language rule, so they are stripped before the check.
        final probe = ar
            .replaceAll('WCAG', '')
            .replaceAll('AA', '')
            .replaceAll('PDF', '');
        expect(latin.hasMatch(probe), isFalse, reason: '${c.id}: $ar');
        expect(digits.hasMatch(ar), isFalse, reason: c.id);
      }
    }
    expect(clauseExamples.length, clauses.length);
  });
}
