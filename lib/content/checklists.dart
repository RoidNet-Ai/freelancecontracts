import '../models.dart';

/// The pre-send and pre-sign checklist. Each item is one thing that goes
/// wrong often enough to be worth a line.
const List<ChecklistItem> checklist = [
  ChecklistItem(
    'k1',
    'The client is a real, identifiable business or person.',
    'العميل جهة أو شخص حقيقي ويمكن التحقق منه.',
  ),
  ChecklistItem(
    'k2',
    'The work is described as deliverables, not as an effort.',
    'العمل موصوف كمخرجات لا كمجهود.',
  ),
  ChecklistItem(
    'k3',
    'The number of revision rounds is written down.',
    'عدد جولات المراجعة مكتوب.',
  ),
  ChecklistItem(
    'k4',
    'The fee, the currency and who pays the transfer fees are stated.',
    'الأجر والعملة ومن يدفع رسوم التحويل مذكورة.',
  ),
  ChecklistItem(
    'k5',
    'There is a deposit, and work does not start before it clears.',
    'هناك دفعة مقدمة، ولا يبدأ العمل قبل تحصيلها.',
  ),
  ChecklistItem(
    'k6',
    'Payment terms name a number of days, not "on completion".',
    'شروط الدفع تحدد عدد أيام، لا "عند الإنجاز".',
  ),
  ChecklistItem(
    'k7',
    'A late fee is mentioned, even if you never charge it.',
    'غرامة التأخير مذكورة، حتى إن لم تطبقها أبداً.',
  ),
  ChecklistItem(
    'k8',
    'Ownership transfers on final payment, not on signature.',
    'الملكية تنتقل عند الدفع النهائي لا عند التوقيع.',
  ),
  ChecklistItem(
    'k9',
    'You keep the right to show the work in your portfolio.',
    'تحتفظ بحق عرض العمل في معرض أعمالك.',
  ),
  ChecklistItem(
    'k10',
    'Your pre-existing tools and templates stay yours.',
    'أدواتك وقوالبك السابقة تبقى لك.',
  ),
  ChecklistItem(
    'k11',
    'Third-party costs (fonts, stock, printing, travel) are allocated.',
    'تكاليف الأطراف الثالثة (خطوط، صور، طباعة، سفر) موزعة بوضوح.',
  ),
  ChecklistItem(
    'k12',
    'The client has one named approver.',
    'لدى العميل معتمد واحد محدد بالاسم.',
  ),
  ChecklistItem(
    'k13',
    'Delays caused by the client move the deadline.',
    'التأخير الناتج عن العميل يحرك الموعد النهائي.',
  ),
  ChecklistItem(
    'k14',
    'There is a cancellation fee and a notice period.',
    'هناك تعويض إلغاء ومدة إشعار.',
  ),
  ChecklistItem(
    'k15',
    'Liability is capped at the fee you were paid.',
    'المسؤولية محددة بسقف يساوي الأجر المستلم.',
  ),
  ChecklistItem(
    'k16',
    'Governing law and courts are named.',
    'القانون الحاكم والمحاكم المختصة مذكورة.',
  ),
  ChecklistItem(
    'k17',
    'Confidentiality covers both sides, not just you.',
    'السرية تشمل الطرفين لا طرفك فقط.',
  ),
  ChecklistItem(
    'k18',
    'The whole agreement clause is present, so old chats do not count.',
    'بند كامل الاتفاق موجود، فلا تُحتسب المحادثات القديمة.',
  ),
  ChecklistItem(
    'k19',
    'The invoice says what it is for, not only the amount.',
    'الفاتورة تذكر ما دُفعت مقابله لا المبلغ فقط.',
  ),
  ChecklistItem(
    'k20',
    'There is a pause clause you would actually use.',
    'هناك بند إيقاف تستخدمه فعلاً.',
  ),
  ChecklistItem(
    'k21',
    'Interest or a late fee has a rate and a start date.',
    'للفائدة أو غرامة التأخير نسبة وتاريخ بدء.',
  ),
  ChecklistItem(
    'k22',
    'The revision count is a number, and extra rounds have a price.',
    'عدد المراجعات رقم، والجولات الإضافية لها سعر.',
  ),
  ChecklistItem(
    'k23',
    'Approval has a deadline, so silence cannot stall the project.',
    'الاعتماد له موعد، حتى لا يعطّل الصمت المشروع.',
  ),
  ChecklistItem(
    'k24',
    'You know which court or law applies if it goes wrong.',
    'تعرف أي محكمة أو قانون يُطبق إن حدث خلاف.',
  ),
  ChecklistItem(
    'k25',
    'The start date and the delivery date are both written down.',
    'تاريخ البدء وتاريخ التسليم مكتوبان.',
  ),
  ChecklistItem(
    'k26',
    'You know who owns the working files, not only the final ones.',
    'تعرف من يملك ملفات العمل لا المخرجات النهائية فقط.',
  ),
  ChecklistItem(
    'k27',
    'The notice to end it is a number of days, not "as soon as possible".',
    'مدة الإشعار للإنهاء عدد أيام، لا "في أقرب وقت".',
  ),
  ChecklistItem(
    'k28',
    'The name on the contract matches the entity that pays.',
    'الاسم في العقد مطابق للجهة التي تدفع.',
  ),
  ChecklistItem(
    'k29',
    'You wrote down what is not included, not only what is.',
    'كتبت ما لا يشمله العمل لا ما يشمله فقط.',
  ),
  ChecklistItem(
    'k30',
    'Bringing in help is allowed in writing, if you plan to.',
    'الاستعانة بمساعدة مسموحة كتابةً إن كنت تخطط لها.',
  ),
  ChecklistItem(
    'k31',
    'There is one place where changes are approved, such as email.',
    'هناك مكان واحد لاعتماد التغييرات، كالبريد الإلكتروني.',
  ),
  ChecklistItem(
    'k32',
    'You kept the signed copy, not only the draft.',
    'احتفظت بالنسخة الموقعة لا بالمسودة فقط.',
  ),
];
