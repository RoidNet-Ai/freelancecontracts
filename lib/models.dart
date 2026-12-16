/// One group of content, named in both languages.
class Group {
  const Group(this.id, this.en, this.ar);
  final String id;
  final String en;
  final String ar;
  String name(bool isAr) => isAr ? ar : en;
}

/// A field the contract builder fills in. [labelKey] points into the string
/// table so the form, the contract and the Arabic build all read the same.
class FieldSpec {
  const FieldSpec(this.key, this.labelKey, this.hintKey);
  final String key;
  final String labelKey;
  final String hintKey;
}

/// A contract, written out with {{placeholders}} that the builder replaces.
class ContractTemplate {
  const ContractTemplate({
    required this.id,
    required this.groupId,
    required this.titleEn,
    required this.titleAr,
    required this.summaryEn,
    required this.summaryAr,
    required this.bodyEn,
    required this.bodyAr,
  });

  final String id;
  final String groupId;
  final String titleEn;
  final String titleAr;
  final String summaryEn;
  final String summaryAr;
  final String bodyEn;
  final String bodyAr;

  String title(bool isAr) => isAr ? titleAr : titleEn;
  String summary(bool isAr) => isAr ? summaryAr : summaryEn;
  String body(bool isAr) => isAr ? bodyAr : bodyEn;

  /// The placeholders this template actually uses, in the order they first
  /// appear, so the form only asks for what the wording needs.
  List<String> get placeholders {
    final found = <String>[];
    final pattern = RegExp(r'\{\{(\w+)\}\}');
    for (final match in pattern.allMatches(bodyEn)) {
      final key = match.group(1)!;
      if (!found.contains(key)) found.add(key);
    }
    return found;
  }
}

/// A clause: what it says, what it means, when to insist on it.
class Clause {
  const Clause({
    required this.id,
    required this.groupId,
    required this.titleEn,
    required this.titleAr,
    required this.plainEn,
    required this.plainAr,
    required this.useEn,
    required this.useAr,
    required this.textEn,
    required this.textAr,
  });

  final String id;
  final String groupId;
  final String titleEn;
  final String titleAr;
  final String plainEn;
  final String plainAr;
  final String useEn;
  final String useAr;
  final String textEn;
  final String textAr;

  String title(bool isAr) => isAr ? titleAr : titleEn;
  String plain(bool isAr) => isAr ? plainAr : plainEn;
  String use(bool isAr) => isAr ? useAr : useEn;
  String text(bool isAr) => isAr ? textAr : textEn;
}

/// A letter or email a freelancer has to send at some point, with the moment
/// it is for and the words that do the job.
class Letter {
  const Letter({
    required this.id,
    required this.groupId,
    required this.titleEn,
    required this.titleAr,
    required this.whenEn,
    required this.whenAr,
    required this.subjectEn,
    required this.subjectAr,
    required this.bodyEn,
    required this.bodyAr,
  });

  final String id;
  final String groupId;
  final String titleEn;
  final String titleAr;
  final String whenEn;
  final String whenAr;
  final String subjectEn;
  final String subjectAr;
  final String bodyEn;
  final String bodyAr;

  String title(bool isAr) => isAr ? titleAr : titleEn;
  String when(bool isAr) => isAr ? whenAr : whenEn;
  String subject(bool isAr) => isAr ? subjectAr : subjectEn;
  String body(bool isAr) => isAr ? bodyAr : bodyEn;
}

class ChecklistItem {
  const ChecklistItem(this.id, this.en, this.ar);
  final String id;
  final String en;
  final String ar;
  String text(bool isAr) => isAr ? ar : en;
}

/// Every field the builder can ask for, in the order the form shows them.
const List<FieldSpec> allFields = [
  FieldSpec('freelancer', 'fieldFreelancer', 'fieldFreelancerHint'),
  FieldSpec('client', 'fieldClient', 'fieldClientHint'),
  FieldSpec('project', 'fieldProject', 'fieldProjectHint'),
  FieldSpec('scope', 'fieldScope', 'fieldScopeHint'),
  FieldSpec('fee', 'fieldFee', 'fieldFeeHint'),
  FieldSpec('deposit', 'fieldDeposit', 'fieldDepositHint'),
  FieldSpec('terms', 'fieldTerms', 'fieldTermsHint'),
  FieldSpec('revisions', 'fieldRevisions', 'fieldRevisionsHint'),
  FieldSpec('start', 'fieldStart', 'fieldStart'),
  FieldSpec('deadline', 'fieldDeadline', 'fieldDeadline'),
  FieldSpec('jurisdiction', 'fieldJurisdiction', 'fieldJurisdictionHint'),
  FieldSpec('lateFee', 'fieldLateFee', 'fieldLateFeeHint'),
  FieldSpec('notes', 'fieldNotes', 'fieldNotesHint'),
];

FieldSpec fieldSpec(String key) =>
    allFields.firstWhere((f) => f.key == key, orElse: () => FieldSpec(key, key, key));

/// One rung of the late-payment ladder: when to act, what to do, what to say.
class PaymentStep {
  const PaymentStep(this.id, this.whenEn, this.whenAr, this.titleEn,
      this.titleAr, this.bodyEn, this.bodyAr, this.wordsEn, this.wordsAr);

  final String id;
  final String whenEn;
  final String whenAr;
  final String titleEn;
  final String titleAr;
  final String bodyEn;
  final String bodyAr;
  final String wordsEn;
  final String wordsAr;

  String when(bool isAr) => isAr ? whenAr : whenEn;
  String title(bool isAr) => isAr ? titleAr : titleEn;
  String body(bool isAr) => isAr ? bodyAr : bodyEn;
  String words(bool isAr) => isAr ? wordsAr : wordsEn;
}
