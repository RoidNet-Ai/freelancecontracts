import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:freelancecontracts/content/checklists.dart';
import 'package:freelancecontracts/content/clauses.dart';
import 'package:freelancecontracts/content/ladder.dart';
import 'package:freelancecontracts/content/letters.dart';
import 'package:freelancecontracts/content/templates.dart';
import 'package:freelancecontracts/core/access.dart';

/// Every number a person can read has to agree with what the app holds.
void main() {
  // The store sheet prints these numbers and refuses to print its own: the
  // render reads store/counts.json and stops when a placeholder is missing.
  test('writes store/counts.json for the store sheet', () {
    final forSheet = <String, String>{
      'contracts': '${templates.length}',
      'clauses': '${clauses.length}',
      'letters': '${letters.length}',
      'checks': '${checklist.length}',
      'steps': '${paymentLadder.length}',
      'freecontracts': '${Access.freeTemplateIds.length}',
      'freeclauses': '${Access.freeClauseIds.length}',
      'freeletters': '${Access.freeLetterIds.length}',
      'procontracts': '${templates.length - Access.freeTemplateIds.length}',
      'proclauses': '${clauses.length - Access.freeClauseIds.length}',
      'proletters': '${letters.length - Access.freeLetterIds.length}',
    };
    File('store/counts.json')
      ..createSync(recursive: true)
      ..writeAsStringSync(
          '${const JsonEncoder.withIndent('  ').convert(forSheet)}\n');
  });

  final counts = <String, int>{
    'contract': templates.length,
    'contracts': templates.length,
    'clause': clauses.length,
    'clauses': clauses.length,
    'letter': letters.length,
    'letters': letters.length,
    'check': checklist.length,
    'checks': checklist.length,
    'step': paymentLadder.length,
    'steps': paymentLadder.length,
  };

  final files = <String>[
    'README.md',
    'fastlane/metadata/android/en-US/full_description.txt',
    'fastlane/metadata/android/ar/full_description.txt',
    'fastlane/metadata/android/en-US/short_description.txt',
    'fastlane/metadata/android/ar/short_description.txt',
  ];

  test('typed counts in the copy match the content', () {
    final pattern = RegExp(
        r'(\d+)[\s-]+(point\s+)?(contracts?|clauses?|letters?|checks?|steps?)',
        caseSensitive: false);
    // The free slice is smaller on purpose and is pinned below.
    const smallerOnPurpose = {'10 contracts', '27 clauses', '12 letters'};
    final wrong = <String>[];
    for (final path in files) {
      final file = File(path);
      if (!file.existsSync()) continue;
      for (final match in pattern.allMatches(file.readAsStringSync())) {
        final number = int.parse(match.group(1)!);
        final noun = match.group(3)!.toLowerCase();
        if (smallerOnPurpose.contains('$number $noun')) continue;
        final actual = counts[noun];
        if (actual != null && number != actual) {
          wrong.add('$path: "${match.group(0)}" but the app has $actual');
        }
      }
    }
    expect(wrong, isEmpty, reason: wrong.join('\n'));
  });

  test('the free slice in the copy matches the paywall', () {
    final readme = File('README.md').readAsStringSync();
    expect(
        readme.contains('${Access.freeTemplateIds.length} contracts'), isTrue);
    expect(readme.contains('${Access.freeClauseIds.length} clauses'), isTrue);
    expect(readme.contains('${Access.freeLetterIds.length} letters'), isTrue);
  });

  test('the frame copy carries no typed counts', () {
    final config = File('store/art_config.json').readAsStringSync();
    final typed = RegExp(
            r'"\s*\d+\s+(contracts?|clauses?|letters?|checks?|steps?)"')
        .allMatches(config)
        .map((m) => m.group(0))
        .toList();
    expect(typed, isEmpty, reason: typed.join(', '));
  });
}
