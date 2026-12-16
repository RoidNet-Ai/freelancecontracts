import 'letters.dart';

/// What each placeholder in a letter is called when it is shown, in both
/// languages. A letter is sent as plain text, so the placeholder becomes a
/// bracketed prompt the person replaces, never a raw {{token}}.
const Map<String, List<String>> letterBlanks = {
  'client': ['client name', 'اسم العميل'],
  'freelancer': ['your name', 'اسمك'],
  'project': ['project name', 'اسم المشروع'],
  'fee': ['amount', 'المبلغ'],
  'amount': ['amount', 'المبلغ'],
  'date': ['date', 'التاريخ'],
  'deadline': ['delivery date', 'تاريخ التسليم'],
  'invoice': ['invoice number', 'رقم الفاتورة'],
  'interest': ['interest so far', 'الفائدة حتى الآن'],
  'due': ['original due date', 'تاريخ الاستحقاق الأصلي'],
  'percent': ['percent', 'النسبة'],
  'rounds': ['number of rounds', 'عدد الجولات'],
  'scope': ['what is included', 'ما يشمله العمل'],
  'terms': ['payment terms', 'شروط الدفع'],
};

/// Replaces every {{key}} in [text] with a bracketed, readable prompt.
String letterText(String text, bool isAr) {
  return text.replaceAllMapped(RegExp(r'\{\{(\w+)\}\}'), (m) {
    final label = letterBlanks[m.group(1)!];
    return '[${label == null ? m.group(1) : label[isAr ? 1 : 0]}]';
  });
}

/// Every placeholder the letters use, for the test that checks they all have
/// a readable name.
Set<String> lettersPlaceholders() {
  final found = <String>{};
  final pattern = RegExp(r'\{\{(\w+)\}\}');
  for (final l in letters) {
    for (final t in [l.subjectEn, l.subjectAr, l.bodyEn, l.bodyAr]) {
      found.addAll(pattern.allMatches(t).map((m) => m.group(1)!));
    }
  }
  return found;
}
