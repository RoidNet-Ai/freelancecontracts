import 'package:flutter_test/flutter_test.dart';
import 'package:freelancecontracts/content/clauses.dart';
import 'package:freelancecontracts/content/templates.dart';
import 'package:freelancecontracts/contract_engine.dart';
import 'package:freelancecontracts/core/access.dart';
import 'package:freelancecontracts/core/pdf_export.dart';

void main() {
  test('empty Arabic field shows an Arabic bracket label', () {
    final filled = fillContract(
      'بين {{freelancer}} و{{client}}',
      {'freelancer': 'سارة'},
      emptyLabels: {'client': 'اسم العميل'},
    );
    expect(filled, contains('[اسم العميل]'));
    expect(filled.contains('[client]'), isFalse);
  });

  test('picked clauses are inserted before the signature block', () {
    final body = templates.first.bodyEn;
    final out = insertClauses(
      body,
      [(title: 'Late payment', text: 'A late fee applies.')],
      heading: 'Extra clauses',
    );
    expect(out.indexOf('Extra clauses'), lessThan(out.indexOf('SIGNED')));
    expect(out, contains('1. Late payment'));
    final ar = insertClauses(
      templates.first.bodyAr,
      [(title: 'غرامة التأخير', text: 'تطبق غرامة.')],
      heading: 'بنود إضافية',
    );
    expect(ar.indexOf('بنود إضافية'), lessThan(ar.indexOf('التوقيعات')));
  });

  test('free clause slice is the real 27 of 63', () {
    expect(clauses.length, 63);
    expect(Access.freeClauseIds.length, 27);
    expect(Access.freeTemplateIds.length, 10);
    expect(Access.freeLetterIds.length, 12);
  });

  test('PDF blocks split headings and latin digits are enforced', () {
    final blocks = pdfBlocks('TITLE\n\n1. The work\nDeliver it.\n\nPlain text.');
    expect(blocks.first.heading, isTrue);
    expect(blocks[1].heading, isTrue);
    expect(blocks[2].text, 'Deliver it.');
    expect(latinDigits('المبلغ ٢٤٠٠'), 'المبلغ 2400');
  });
}
