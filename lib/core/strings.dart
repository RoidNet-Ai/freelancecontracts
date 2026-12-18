import 'package:flutter/foundation.dart';

/// Every string the UI draws, in English and Arabic. Arabic is written as
/// Arabic (not a translation of English word order), and numbers stay in
/// Latin digits everywhere, which the tests enforce.
class AppStrings {
  const AppStrings(this.locale);

  final String locale;
  bool get isAr => locale == 'ar';

  static const Map<String, List<String>> table = {
    'appName': ['Freelance Contract Kit', 'عقود العمل الحر'],
    'appTagline': [
      'Contracts, clauses and client letters that hold up.',
      'عقود وبنود ورسائل عملاء تحمي حقك.',
    ],
    'heroContracts': [
      'Pick a contract, fill it in, send it.',
      'اختر عقداً، املأه، وأرسله.',
    ],
    'heroClauses': [
      'Each clause in four short steps.',
      'كل بند في أربع خطوات قصيرة.',
    ],
    'heroLetters': [
      'The words for the awkward emails.',
      'كلمات الرسائل المحرجة جاهزة.',
    ],
    'heroTools': [
      'Four calculators and a late-payment ladder.',
      'أربع حاسبات وسلّم للتأخير في السداد.',
    ],
    'heroChecklist': ['Check it off before you sign.', 'راجعها قبل أن توقّع.'],
    'countClauses': ['{n} Clauses', '{n} بنداً'],
    'heroClausesCount': [
      '{n} clauses, each in four short steps.',
      '{n} بنداً، كل بند في أربع خطوات قصيرة.',
    ],
    'heroLettersCount': [
      '{n} letters for the awkward emails.',
      '{n} رسالة للمواقف المحرجة.',
    ],
    'countLetters': ['{n} Letters', '{n} رسالة'],
    'flowExample': ['For example', 'مثال'],
    'flowRisk': ['Without it', 'بدونه'],
    'homeTemplates': ['Contracts', 'العقود'],
    'homeClauses': ['Clauses', 'البنود'],
    'homeLetters': ['Letters', 'الرسائل'],
    'homeTools': ['Tools', 'الأدوات'],
    'homeSaved': ['Saved', 'المحفوظات'],
    'homeChecklist': ['Checklist', 'قائمة الفحص'],
    'settings': ['Settings', 'الإعدادات'],
    'language': ['Language', 'اللغة'],
    'english': ['English', 'الإنجليزية'],
    'arabic': ['Arabic', 'العربية'],
    'search': ['Search', 'بحث'],
    'searchHint': [
      'Search contracts, clauses, letters',
      'ابحث في العقود والبنود والرسائل',
    ],
    'noResults': [
      'Nothing matches that search.',
      'لا يوجد ما يطابق هذا البحث.',
    ],
    'copy': ['Copy', 'نسخ'],
    'copied': ['Copied', 'تم النسخ'],
    'share': ['Share', 'مشاركة'],
    'save': ['Save', 'حفظ'],
    'saved': ['Saved', 'تم الحفظ'],
    'delete': ['Delete', 'حذف'],
    'cancel': ['Cancel', 'إلغاء'],
    'done': ['Done', 'تم'],
    'close': ['Close', 'إغلاق'],
    'next': ['Next', 'التالي'],
    'back': ['Back', 'رجوع'],
    'start': ['Start', 'ابدأ'],
    'continue': ['Continue', 'متابعة'],
    'build': ['Build contract', 'أنشئ العقد'],
    'preview': ['Preview', 'معاينة'],
    'edit': ['Edit', 'تعديل'],
    'reset': ['Reset', 'إعادة تعيين'],
    'clear': ['Clear', 'مسح'],
    'all': ['All', 'الكل'],
    'readMore': ['Read more', 'اقرأ المزيد'],
    'whatItMeans': ['What it means', 'ماذا يعني'],
    'whenToUse': ['When to use it', 'متى تستخدمه'],
    'sampleWording': ['Sample wording', 'صياغة نموذجية'],
    'whenToSend': ['When to send it', 'متى ترسلها'],
    'subject': ['Subject', 'الموضوع'],
    'body': ['Message', 'النص'],
    'template': ['Template', 'النموذج'],
    'clausesIncluded': ['Clauses in this contract', 'البنود في هذا العقد'],
    'fields': ['Your details', 'بياناتك'],
    'fieldClient': ['Client name', 'اسم العميل'],
    'fieldClientHint': ['e.g. Northwind Studio', 'مثال: شركة النور'],
    'fieldFreelancer': ['Your name or business', 'اسمك أو اسم نشاطك'],
    'fieldFreelancerHint': [
      'e.g. Sara Haddad Design',
      'مثال: سارة حداد للتصميم',
    ],
    'fieldProject': ['Project title', 'اسم المشروع'],
    'fieldProjectHint': [
      'e.g. Brand identity refresh',
      'مثال: تجديد الهوية البصرية',
    ],
    'fieldScope': ['What you will deliver', 'ما ستقدمه'],
    'fieldScopeHint': [
      'Deliverables, in a sentence or two',
      'المخرجات في سطر أو سطرين',
    ],
    'fieldFee': ['Fee', 'الأجر'],
    'fieldFeeHint': ['e.g. 2,400 USD', 'مثال: 2400 دولار'],
    'fieldDeposit': ['Deposit', 'الدفعة المقدمة'],
    'fieldDepositHint': ['e.g. 50% on signing', 'مثال: 50 بالمئة عند التوقيع'],
    'fieldTerms': ['Payment terms', 'شروط الدفع'],
    'fieldTermsHint': [
      'e.g. Net 14 from invoice date',
      'مثال: خلال 14 يوماً من تاريخ الفاتورة',
    ],
    'fieldRevisions': ['Revisions included', 'عدد المراجعات المشمولة'],
    'fieldRevisionsHint': ['e.g. Two rounds', 'مثال: جولتان'],
    'fieldStart': ['Start date', 'تاريخ البدء'],
    'fieldDeadline': ['Delivery date', 'تاريخ التسليم'],
    'fieldJurisdiction': ['Governing law', 'القانون الحاكم'],
    'fieldJurisdictionHint': [
      'e.g. England and Wales',
      'مثال: قوانين دولة الإمارات',
    ],
    'fieldLateFee': ['Late payment fee', 'غرامة التأخير'],
    'fieldLateFeeHint': ['e.g. 1.5% per month', 'مثال: 1.5 بالمئة شهرياً'],
    'fieldNotes': ['Anything else', 'أي تفاصيل أخرى'],
    'fieldNotesHint': ['Optional clause or note', 'بند أو ملاحظة اختيارية'],
    'required': ['Required', 'مطلوب'],
    'emptyContract': [
      'Fill the client and project fields first.',
      'املأ بيانات العميل والمشروع أولاً.',
    ],
    'signBlock': ['Signatures', 'التوقيعات'],
    'signFreelancer': [
      'Freelancer signature and date',
      'توقيع المستقل والتاريخ',
    ],
    'signClient': ['Client signature and date', 'توقيع العميل والتاريخ'],
    'toolLateFee': ['Late fee calculator', 'حاسبة غرامة التأخير'],
    'toolDeposit': ['Deposit split', 'تقسيم الدفعة'],
    'toolKillFee': ['Cancellation payout', 'تعويض الإلغاء'],
    'toolRateCheck': [
      'Day rate from project fee',
      'الأجر اليومي من قيمة المشروع',
    ],
    'calcInvoice': ['Invoice amount', 'قيمة الفاتورة'],
    'calcDaysLate': ['Days late', 'أيام التأخير'],
    'calcRate': ['Monthly rate (%)', 'النسبة الشهرية (%)'],
    'calcResult': ['Result', 'النتيجة'],
    'calcLateFeeResult': ['Late fee owed', 'غرامة التأخير المستحقة'],
    'calcTotal': ['New invoice total', 'إجمالي الفاتورة الجديد'],
    'calcProjectFee': ['Project fee', 'قيمة المشروع'],
    'calcWorkDays': ['Working days', 'أيام العمل'],
    'calcDayRate': ['Day rate', 'الأجر اليومي'],
    'calcDepositPct': ['Deposit (%)', 'نسبة الدفعة (%)'],
    'calcDepositNow': ['Due now', 'المستحق الآن'],
    'calcBalance': ['Balance on delivery', 'المتبقي عند التسليم'],
    'calcKillFeePct': ['Cancellation fee (%)', 'نسبة التعويض (%)'],
    'calcKillFeeResult': ['Payout if cancelled', 'التعويض عند الإلغاء'],
    'checklistIntro': [
      'Run this before you send a contract, and again before you sign one.',
      'مر على هذه القائمة قبل إرسال العقد، ومرة أخرى قبل التوقيع.',
    ],
    'checklistProgress': ['Done', 'المكتمل'],
    'savedEmpty': [
      'Contracts you build are saved here, on this device only.',
      'العقود التي تنشئها تُحفظ هنا على جهازك فقط.',
    ],
    'savedAt': ['Saved', 'حُفظ'],
    'deleteSaved': ['Delete this contract?', 'حذف هذا العقد؟'],
    'onboardingTitle1': ['Never work without a contract', 'لا تعمل بلا عقد'],
    'onboardingBody1': [
      'Contracts written for freelance work, ready to fill in and send. Fixed fee, hourly, retainer, software, translation, NDA, licence and more.',
      'عقود مكتوبة للعمل الحر، جاهزة للتعبئة والإرسال. مبلغ ثابت، بالساعة، شهري، برمجيات، ترجمة، اتفاقية سرية، ترخيص وغيرها.',
    ],
    'onboardingTitle2': ['Know what every clause does', 'اعرف وظيفة كل بند'],
    'onboardingBody2': [
      'A clause library in plain language: what it means, when to insist on it, and the wording that has held up.',
      'مكتبة بنود بلغة واضحة: ماذا يعني البند، ومتى تتمسك به، والصياغة التي تصمد.',
    ],
    'onboardingTitle3': ['Letters for the hard part', 'رسائل للحظة الصعبة'],
    'onboardingBody3': [
      'Chasing a late invoice, refusing free extra work, raising your price, ending a project well. Written, polite, firm.',
      'متابعة فاتورة متأخرة، رفض عمل إضافي مجاني، رفع سعرك، إنهاء مشروع بلياقة. مكتوبة بأدب وحزم.',
    ],
    'disclaimer': [
      'Templates and guidance, not legal advice. Laws differ by country and by project; for a large or unusual engagement, have a lawyer read the final contract.',
      'هذه نماذج وإرشادات وليست استشارة قانونية. تختلف القوانين بين الدول وبين المشاريع؛ في الأعمال الكبيرة أو غير المعتادة، اطلب من محامٍ مراجعة العقد النهائي.',
    ],
    'legalNote': ['Legal', 'قانوني'],
    'settingsGeneral': ['General', 'عام'],
    'settingsAbout': ['About', 'حول التطبيق'],
    'settingsRemoveAds': ['Remove ads', 'إزالة الإعلانات'],
    'settingsRate': ['Rate this app', 'قيّم التطبيق'],
    'settingsShare': ['Tell a freelancer', 'أخبر مستقلاً'],
    'settingsPrivacy': ['Privacy policy', 'سياسة الخصوصية'],
    'settingsTerms': ['Terms of use', 'شروط الاستخدام'],
    'settingsOurApps': ['More apps', 'تطبيقات أخرى'],
    'settingsSupport': ['Contact us', 'اتصل بنا'],
    'settingsVersion': ['Version', 'الإصدار'],
    'settingsWhatsapp': ['WhatsApp', 'واتساب'],
    'paywallTitle': ['Everything unlocked', 'كل شيء مفتوح'],
    'paywallFree': [
      '{contracts} contracts, {clauses} clauses and {letters} letters are free, forever. Tools, the checklist and the late-payment ladder are free too.',
      '{contracts} عقداً و{clauses} بنداً و{letters} رسالة مجانية للأبد. والأدوات وقائمة الفحص وسلّم التأخير مجانية أيضاً.',
    ],
    'paywallPro': [
      'Pro opens every contract, the whole clause library and every letter, and removes all ads.',
      'يفتح Pro كل العقود ومكتبة البنود كاملة وكل الرسائل، ويزيل كل الإعلانات.',
    ],
    'paywallYearly': ['Yearly', 'سنوي'],
    'paywallLifetime': ['Lifetime', 'مدى الحياة'],
    'paywallBest': ['Best value', 'الأفضل قيمة'],
    'paywallBuy': ['Unlock', 'افتح'],
    'paywallRestore': ['Restore purchase', 'استعادة الشراء'],
    'paywallClose': ['Not now', 'ليس الآن'],
    'paywallUnavailable': [
      'Purchases are not available right now. Try again later.',
      'الشراء غير متاح حالياً. حاول لاحقاً.',
    ],
    'lockedTitle': ['Part of Pro', 'ضمن Pro'],
    'lockedBody': [
      'Unlock the full library to read this one.',
      'افتح المكتبة كاملة لقراءة هذا.',
    ],
    'unlock': ['See Pro', 'شاهد Pro'],
    'free': ['Free', 'مجاني'],
    'pro': ['Pro', 'Pro'],
    'step': ['Step', 'خطوة'],
    'of': ['of', 'من'],
    'words': ['words', 'كلمة'],
    'contractKit': ['Contract kit', 'حزمة العقد'],
    'openTemplate': ['Open template', 'افتح النموذج'],
    'useTemplate': ['Use this template', 'استخدم هذا النموذج'],
    'placeholdersNote': [
      'Fill the fields and the wording below fills itself in.',
      'املأ الحقول وستُستبدل الأقواس في النص تلقائياً.',
    ],
    'rawTemplate': ['Blank template', 'النموذج الفارغ'],
    'filled': ['Filled', 'معبأ'],
    'copyContract': ['Copy contract', 'انسخ العقد'],
    'shareContract': ['Share contract', 'شارك العقد'],
    'saveContract': ['Save to device', 'احفظ على الجهاز'],
    'groups': ['Groups', 'المجموعات'],
    'viewAll': ['View all', 'عرض الكل'],
    'proBadge': ['PRO', 'PRO'],
    'adsOff': ['Remove all ads with Pro', 'إزالة كل الإعلانات مع Pro'],
    'toolLadder': ['Late-payment ladder', 'سلّم التأخير في السداد'],
    'ladderTitle': ['When the client does not pay', 'حين لا يدفع العميل'],
    'ladderLead': [
      'Ten steps from the day you send the invoice to the day you decide, with the exact words for each one.',
      'عشر خطوات من يوم إرسال الفاتورة إلى يوم القرار، بالكلمات الدقيقة لكل خطوة.',
    ],
    'flowMeans': ['What it means', 'ما يعنيه'],
    'flowWhen': ['When to insist on it', 'متى تصر عليه'],
    'flowPushback': ['If they push back', 'إن اعترضوا'],
    'flowWording': ['The wording', 'الصياغة'],
    'flowStep': ['Step {n} of {total}', 'الخطوة {n} من {total}'],
    'freeCount': [
      '{free} of {total} free',
      '{free} من {total} مجاناً',
    ],
    'rewardedTitle': [
      'Watch a short ad, open one more',
      'شاهد إعلاناً قصيراً وافتح واحداً إضافياً',
    ],
    'rewardedBody': [
      'Pick any locked item, watch one short ad, and that item stays open on this device. No account, no card.',
      'اختر أي عنصر مقفل، شاهد إعلاناً قصيراً واحداً، ويبقى مفتوحاً على جهازك. بلا حساب وبلا بطاقة.',
    ],
    'rewardedButton': ['Watch and open this one', 'شاهد وافتح هذا'],
    'rewardedUnavailable': [
      'Ads are not available right now. The free items stay open, and Pro opens everything.',
      'الإعلانات غير متاحة حالياً. العناصر المجانية تبقى مفتوحة، وPro يفتح كل شيء.',
    ],
    'rewardedDone': ['Opened. It stays open on this device.', 'تم الفتح. يبقى مفتوحاً على جهازك.'],
    'discountTitle': ['Wait: a lower price', 'انتظر: سعر أقل'],
    'discountBody': [
      'The same Pro, for less. This price comes from the store, and closing this page takes you home.',
      'نفس Pro بسعر أقل. هذا السعر من المتجر، وإغلاق هذه الصفحة يعيدك للرئيسية.',
    ],
    'discountUnavailable': [
      'The lower price is not available in the store yet. The normal price is still on the Pro page.',
      'السعر الأقل غير متاح في المتجر بعد. السعر العادي ما زال في صفحة Pro.',
    ],
    'paywallTerms': ['Terms of use', 'شروط الاستخدام'],
    'paywallPrivacy': ['Privacy policy', 'سياسة الخصوصية'],
    'savedExplain': [
      'Contracts you build are saved here. Tap Edit to change the title or the text, or Delete to remove one. Nothing leaves this device.',
      'العقود التي تنشئها تُحفظ هنا. اضغط تعديل لتغيير العنوان أو النص، أو حذف لإزالة واحد. لا شيء يغادر جهازك.',
    ],
    'editSavedTitle': ['Edit saved contract', 'تعديل العقد المحفوظ'],
    'savedTitleLabel': ['Title', 'العنوان'],
    'savedBodyLabel': ['Contract text', 'نص العقد'],
    'deleteSavedBody': [
      'Delete "{title}"? Only this saved contract is removed.',
      'حذف "{title}"؟ يُزال هذا العقد المحفوظ فقط.',
    ],
    'howItWorks': ['How it works', 'كيف يعمل التطبيق'],
    'privacyOptions': ['Ad privacy choices', 'خيارات خصوصية الإعلانات'],
    'openFailed': ['Could not open that link.', 'تعذر فتح الرابط.'],
    'adLabel': ['Ad', 'إعلان'],
    'addClauses': ['Add clauses to this contract', 'أضف بنوداً إلى هذا العقد'],
    'addClausesExplain': [
      'Pick extra clauses and they are added to your contract before the signature lines. Free clauses are open. Locked clauses stay locked until Pro or a rewarded ad opens them.',
      'اختر بنوداً إضافية وستُضاف إلى عقدك قبل سطور التوقيع. البنود المجانية مفتوحة، والمقفلة تبقى مقفلة حتى يفتحها Pro أو إعلان مكافأة.',
    ],
    'searchClausesHint': ['Search clauses', 'ابحث في البنود'],
    'searchLettersHint': ['Search letters', 'ابحث في الرسائل'],
    'selectedClauses': ['Clauses you added', 'البنود التي أضفتها'],
    'extraClausesHeading': ['Extra clauses', 'بنود إضافية'],
    'removeClause': ['Remove', 'إزالة'],
    'sharePdf': ['Share PDF', 'شارك PDF'],
    'savePdf': ['Save PDF', 'احفظ PDF'],
    'pdfSaved': ['PDF saved: {name}', 'تم حفظ PDF: {name}'],
    'pdfFailed': ['Could not make the PDF. Try again.', 'تعذر إنشاء PDF. حاول مرة أخرى.'],
    'favorites': ['Favorites', 'المفضلة'],
    'favoritesEmpty': [
      'Nothing here yet. Tap the bookmark on a contract, clause or letter and it will wait for you here.',
      'لا شيء هنا بعد. اضغط علامة الحفظ على عقد أو بند أو رسالة وسيبقى هنا بانتظارك.',
    ],
    'favoritesExplain': [
      'Your marked contracts, clauses and letters. Tap one to open it, or tap Remove to take it off this list.',
      'عقودك وبنودك ورسائلك المعلّمة. اضغط واحداً لفتحه، أو اضغط إزالة لحذفه من هذه القائمة.',
    ],
    'removeFavorite': ['Remove from favorites', 'إزالة من المفضلة'],
    'myProfile': ['My details', 'بياناتي'],
    'profileExplain': [
      'Save your name and your usual terms once. They fill the contract form and the letters for you. You can edit or delete them here at any time.',
      'احفظ اسمك وشروطك المعتادة مرة واحدة، وستُملأ في نموذج العقد والرسائل تلقائياً. يمكنك تعديلها أو حذفها هنا في أي وقت.',
    ],
    'profileSaved': ['Your details are saved', 'تم حفظ بياناتك'],
    'deleteProfile': ['Delete my details', 'حذف بياناتي'],
    'deleteProfileBody': [
      'Delete your saved details? Contracts you already saved do not change.',
      'حذف بياناتك المحفوظة؟ العقود التي حفظتها من قبل لن تتغير.',
    ],
    'duplicate': ['Duplicate', 'تكرار'],
    'copySuffix': [' (copy)', ' (نسخة)'],
    'duplicated': ['Copied. The new one is in your saved list.', 'تم التكرار. النسخة الجديدة في محفوظاتك.'],
    'fillLetter': ['Fill in your details', 'املأ بياناتك'],
    'fillLetterExplain': [
      'Type your details and the letter fills itself in. Leave a box empty and it stays as a clear bracket to fill later.',
      'اكتب بياناتك وستُملأ الرسالة تلقائياً. اترك أي خانة فارغة وستبقى قوساً واضحاً تملؤه لاحقاً.',
    ],
    'onboardingTitle4': ['Add clauses, send a PDF', 'أضف بنوداً وأرسل PDF'],
    'onboardingBody4': [
      'While you build a contract, add any clause from the library before the signature lines. Then share or save a clean PDF. Save your details once in My details and the forms fill themselves.',
      'أثناء بناء العقد، أضف أي بند من المكتبة قبل سطور التوقيع، ثم شارك أو احفظ PDF نظيفاً. واحفظ بياناتك مرة واحدة في بياناتي وستُملأ النماذج تلقائياً.',
    ],
    'settingsSupportEmail': ['Email support', 'الدعم بالبريد'],
    'aboutDeveloper': ['Made by RoidNet', 'من تطوير RoidNet'],
  };

  static const List<String> locales = ['en', 'ar'];

  String operator [](String key) {
    final row = table[key];
    if (row == null) return key;
    return isAr ? row[1] : row[0];
  }

  String get appName => this['appName'];
  String get tagline => this['appTagline'];
  String get disclaimerText => this['disclaimer'];
}

/// The locale every widget reads. A ValueNotifier keeps the whole tree in
/// one language without threading a context through every screen.
final ValueNotifier<String> appLocale = ValueNotifier<String>('en');

AppStrings get s => AppStrings(appLocale.value);

/// Numbers are Latin digits in both languages, always.
String num0(num value) => value.toStringAsFixed(0);

String num2(num value) => value.toStringAsFixed(2);

String money(num value, [String symbol = '']) {
  final parts = value.abs().toStringAsFixed(2).split('.');
  final head = parts[0];
  final buffer = StringBuffer();
  for (var i = 0; i < head.length; i++) {
    if (i > 0 && (head.length - i) % 3 == 0) buffer.write(',');
    buffer.write(head[i]);
  }
  final sign = value < 0 ? '-' : '';
  final out = '$sign$buffer.${parts[1]}';
  return symbol.isEmpty ? out : '$out $symbol';
}
