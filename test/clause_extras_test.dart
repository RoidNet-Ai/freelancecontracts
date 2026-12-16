import 'package:flutter_test/flutter_test.dart';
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
      final probe = text.replaceAll('VAT', '').replaceAll('IP', '');
      if (latin.hasMatch(probe) || digits.hasMatch(probe)) {
        offenders.add('${entry.key}: $text');
      }
    }
    expect(offenders, isEmpty, reason: offenders.join('\n'));
  });
}
