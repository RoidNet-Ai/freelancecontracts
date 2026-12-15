import '../models.dart';

/// Contract families.
const List<Group> templateGroups = [
  Group('project', 'Project work', 'أعمال المشاريع'),
  Group('ongoing', 'Ongoing work', 'الأعمال المستمرة'),
  Group('special', 'Special purpose', 'أغراض خاصة'),
];

/// Clause families.
const List<Group> clauseGroups = [
  Group('payment', 'Payment', 'الدفع'),
  Group('scope', 'Scope and revisions', 'النطاق والمراجعات'),
  Group('ip', 'Ownership and rights', 'الملكية والحقوق'),
  Group('confidential', 'Confidentiality', 'السرية'),
  Group('ending', 'Ending the work', 'إنهاء العمل'),
  Group('risk', 'Risk and liability', 'المخاطر والمسؤولية'),
  Group('relation', 'Working relationship', 'طبيعة العلاقة'),
  Group('law', 'Law and notices', 'القانون والتبليغ'),
];

/// Letter families.
const List<Group> letterGroups = [
  Group('money', 'Money', 'المال'),
  Group('scope2', 'Scope and expectations', 'النطاق والتوقعات'),
  Group('relation2', 'Relationships', 'العلاقات'),
];

String groupName(List<Group> groups, String id, bool isAr) {
  for (final g in groups) {
    if (g.id == id) return g.name(isAr);
  }
  return id;
}
