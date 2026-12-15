import 'package:flutter_test/flutter_test.dart';
import 'package:freelancecontracts/content/clauses.dart';
import 'package:freelancecontracts/content/letters.dart';
import 'package:freelancecontracts/content/templates.dart';
import 'package:freelancecontracts/core/strings.dart';

/// Arabic-Indic and extended Arabic-Indic digits. The user's rule is Latin
/// digits in every language, so none of these may appear anywhere.
final _arabicDigits = RegExp(r'[\u0660-\u0669\u06F0-\u06F9]');

void main() {
  test('every string row is written in both languages', () {
    for (final entry in AppStrings.table.entries) {
      expect(entry.value.length, 2, reason: entry.key);
      expect(entry.value[0].trim(), isNotEmpty, reason: entry.key);
      expect(entry.value[1].trim(), isNotEmpty, reason: entry.key);
    }
  });

  test('Arabic is Arabic, not a copy of the English', () {
    final untranslated = <String>[];
    for (final entry in AppStrings.table.entries) {
      final en = entry.value[0];
      final ar = entry.value[1];
      if (en == ar && RegExp(r'[A-Za-z]{4,}').hasMatch(en)) {
        untranslated.add(entry.key);
      }
    }
    expect(untranslated, isEmpty, reason: 'untranslated: $untranslated');
  });

  test('no Arabic-Indic digits in the UI strings', () {
    for (final entry in AppStrings.table.entries) {
      for (final value in entry.value) {
        expect(_arabicDigits.hasMatch(value), isFalse,
            reason: '${entry.key}: $value');
      }
    }
  });

  test('no Arabic-Indic digits in any content', () {
    for (final t in templates) {
      for (final text in [t.titleAr, t.summaryAr, t.bodyAr]) {
        expect(_arabicDigits.hasMatch(text), isFalse, reason: t.id);
      }
    }
    for (final c in clauses) {
      for (final text in [c.plainAr, c.useAr, c.textAr]) {
        expect(_arabicDigits.hasMatch(text), isFalse, reason: c.id);
      }
    }
    for (final l in letters) {
      for (final text in [l.subjectAr, l.bodyAr]) {
        expect(_arabicDigits.hasMatch(text), isFalse, reason: l.id);
      }
    }
  });

  test('money keeps Latin digits and two decimals', () {
    expect(money(1234.5), '1,234.50');
    expect(money(0), '0.00');
    expect(money(1234567.891), '1,234,567.89');
    expect(_arabicDigits.hasMatch(money(1234.5)), isFalse);
  });

  test('the Arabic table renders when the locale is Arabic', () {
    const ar = AppStrings('ar');
    expect(ar['settings'], 'الإعدادات');
    const en = AppStrings('en');
    expect(en['settings'], 'Settings');
  });
}
