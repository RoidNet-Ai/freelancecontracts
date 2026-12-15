import 'package:flutter_test/flutter_test.dart';
import 'package:freelancecontracts/content/templates.dart';
import 'package:freelancecontracts/contract_engine.dart';

void main() {
  final template = templates.first;

  test('filling a contract replaces every placeholder', () {
    final filled = fillContract(template.bodyEn, {
      'freelancer': 'Sara Haddad',
      'client': 'Northwind Studio',
      'project': 'Brand refresh',
      'scope': 'A logo and a colour system',
      'fee': '2,400 USD',
      'deposit': '50% on signing',
      'terms': 'Net 14',
      'revisions': 'Two rounds',
      'start': '2027-03-01',
      'jurisdiction': 'England and Wales',
      'lateFee': '1.5% per month',
      'notes': '',
    });
    expect(filled.contains('{{'), isFalse);
    expect(filled.contains('Sara Haddad'), isTrue);
    expect(filled.contains('Northwind Studio'), isTrue);
  });

  test('an empty field becomes a visible prompt, not a hole', () {
    final filled = fillContract('Paid by {{client}}.', {'client': '  '});
    expect(filled, 'Paid by [client].');
  });

  test('the builder insists on the two identifying fields', () {
    expect(isReadyToBuild(template, {}), isFalse);
    expect(isReadyToBuild(template, {'freelancer': 'A'}), isFalse);
    expect(isReadyToBuild(template, {'freelancer': 'A', 'client': 'B'}), isTrue);
  });

  test('late fee is simple daily interest on a 30-day month', () {
    expect(lateFee(invoice: 2000, daysLate: 30, monthlyRatePercent: 1.5),
        closeTo(30, 0.001));
    expect(lateFee(invoice: 2000, daysLate: 0, monthlyRatePercent: 1.5), 0);
    expect(lateFee(invoice: 0, daysLate: 30, monthlyRatePercent: 1.5), 0);
    expect(lateFee(invoice: 2000, daysLate: 15, monthlyRatePercent: 1.5),
        closeTo(15, 0.001));
  });

  test('cancellation pays work done plus a share of what is left', () {
    expect(
      cancellationPayout(fee: 3000, workDonePercent: 40, killFeePercent: 25),
      closeTo(1650, 0.001),
    );
    expect(
      cancellationPayout(fee: 3000, workDonePercent: 100, killFeePercent: 25),
      closeTo(3000, 0.001),
    );
    expect(
      cancellationPayout(fee: 3000, workDonePercent: 0, killFeePercent: 100),
      closeTo(3000, 0.001),
    );
  });

  test('day rate divides the fee by real working days', () {
    expect(dayRate(fee: 2400, days: 12), closeTo(200, 0.001));
    expect(dayRate(fee: 2400, days: 0), 0);
  });

  test('deposit split adds back up to the fee', () {
    final split = depositSplit(fee: 2400, percent: 50);
    expect(split.now, closeTo(1200, 0.001));
    expect(split.balance, closeTo(1200, 0.001));
    final odd = depositSplit(fee: 1000, percent: 33);
    expect(odd.now + odd.balance, closeTo(1000, 0.001));
  });
}
