import 'models.dart';

/// Replaces every {{placeholder}} in [body] with the value the user typed.
/// A field left empty becomes a bracketed prompt rather than disappearing, so
/// a half-filled contract still shows what is missing.
String fillContract(
  String body,
  Map<String, String> values, {
  Map<String, String> emptyLabels = const {},
}) {
  return body.replaceAllMapped(RegExp(r'\{\{(\w+)\}\}'), (match) {
    final key = match.group(1)!;
    final value = values[key]?.trim() ?? '';
    if (value.isEmpty) return '[${emptyLabels[key] ?? key}]';
    return value;
  });
}

/// Adds the picked clauses to a filled contract, before the signature
/// block when the wording has one, so the signatures cover them too.
/// [clauses] are (title, wording) pairs already filled and already
/// checked against the free/Pro gate by the caller.
String insertClauses(
  String body,
  List<({String title, String text})> clauses, {
  required String heading,
}) {
  if (clauses.isEmpty) return body;
  final section = StringBuffer()
    ..writeln(heading)
    ..writeln();
  for (var i = 0; i < clauses.length; i++) {
    section
      ..writeln('${i + 1}. ${clauses[i].title}')
      ..writeln(clauses[i].text.trim())
      ..writeln();
  }
  final markers = [
    RegExp(r'^SIGNED\s*$', multiLine: true),
    RegExp(r'^التوقيعات\s*$', multiLine: true),
    RegExp(r'^Signed (by|for)\b', multiLine: true),
    RegExp(r'^التوقيع:', multiLine: true),
  ];
  var cut = -1;
  for (final marker in markers) {
    final match = marker.firstMatch(body);
    if (match != null && (cut < 0 || match.start < cut)) cut = match.start;
  }
  if (cut < 0) return '${body.trimRight()}\n\n$section';
  return '${body.substring(0, cut).trimRight()}\n\n$section${body.substring(cut)}';
}

/// True when every placeholder that the body uses has a value. The builder
/// only insists on the two that make the document identifiable.
bool isReadyToBuild(ContractTemplate template, Map<String, String> values) {
  for (final key in const ['freelancer', 'client']) {
    if ((values[key] ?? '').trim().isEmpty) return false;
  }
  return true;
}

/// Words in a body, for the "how long is this" line on a template page.
int wordCount(String body) => body
    .split(RegExp(r'\s+'))
    .where((word) => word.trim().isNotEmpty)
    .length;

/// Late fee on an overdue invoice, with simple daily interest.
/// [monthlyRatePercent] is the rate the contract states; a 30-day month is
/// used, which is what most freelance contracts mean by "per month".
double lateFee({
  required double invoice,
  required int daysLate,
  required double monthlyRatePercent,
}) {
  if (invoice <= 0 || daysLate <= 0 || monthlyRatePercent <= 0) return 0;
  final daily = monthlyRatePercent / 100 / 30;
  return invoice * daily * daysLate;
}

/// What is owed if the client cancels: work already done plus the agreed
/// share of what is left.
double cancellationPayout({
  required double fee,
  required double workDonePercent,
  required double killFeePercent,
}) {
  if (fee <= 0) return 0;
  final done = (workDonePercent.clamp(0, 100)) / 100;
  final left = 1 - done;
  final kill = (killFeePercent.clamp(0, 100)) / 100;
  return fee * (done + left * kill);
}

/// Day rate implied by a project fee and the working days it really takes.
double dayRate({required double fee, required double days}) {
  if (fee <= 0 || days <= 0) return 0;
  return fee / days;
}

/// Deposit split: what is due now and what is left for delivery.
({double now, double balance}) depositSplit({
  required double fee,
  required double percent,
}) {
  final p = (percent.clamp(0, 100)) / 100;
  final now = fee * p;
  return (now: now, balance: fee - now);
}
