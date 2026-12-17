import 'clauses_more.dart';

/// What a client says when they push on each clause, and the line that holds
/// the clause without turning it into an argument.
const Map<String, List<String>> clausePushbacks = {
  ...basePushbacks,
  ...morePushbacks,
};

const Map<String, List<String>> basePushbacks = {
  'c-deposit': [
    'Client: "We never pay deposits." You: "Then we start on the first milestone date, and the work holds until it is paid."',
    'العميل: "لا ندفع دفعات مقدمة أبداً." أنت: "إذن نبدأ في تاريخ المرحلة الأولى، ويُحجز العمل حتى سدادها."',
  ],
  'c-milestones': [
    'Client: "Can we do one payment at the end?" You: "One payment is fine, with the fee adjusted for the risk of carrying the whole project."',
    'العميل: "هل ندفع مرة واحدة في النهاية؟" أنت: "دفعة واحدة ممكنة، مع تعديل الأجر مقابل مخاطرة حمل المشروع كله."',
  ],
  'c-late-interest': [
    'Client: "A late fee is unfriendly." You: "It only applies after the due date we both agreed, and it stops the day you pay."',
    'العميل: "غرامة التأخير غير ودية." أنت: "تُطبق فقط بعد تاريخ الاستحقاق الذي اتفقنا عليه، وتتوقف يوم السداد."',
  ],
  'c-expenses': [
    'Client: "Just include expenses in the fee." You: "Happy to, with a stated cap, so neither of us is surprised at the end."',
    'العميل: "أدرج المصروفات في الأجر." أنت: "بكل سرور، بحد أقصى مذكور، حتى لا يُفاجأ أحد في النهاية."',
  ],
  'c-suspension': [
    'Client: "You cannot just stop working." You: "Only while an invoice is overdue, and I restart within two days of payment."',
    'العميل: "لا يمكنك إيقاف العمل ببساطة." أنت: "فقط ما دامت فاتورة متأخرة، وأستأنف خلال يومين من السداد."',
  ],
  'c-scope-definition': [
    'Client: "The scope is obvious." You: "Then it will take one line to write down, and we will both point at the same thing."',
    'العميل: "النطاق واضح." أنت: "إذن يكفي سطر واحد لكتابته، ونشير نحن الاثنان إلى الشيء نفسه."',
  ],
  'c-revisions': [
    'Client: "We need unlimited revisions." You: "Two rounds are included; after that each round is priced, so the work stays affordable."',
    'العميل: "نحتاج مراجعات غير محدودة." أنت: "جولتان مشمولتان، وبعدها تُسعّر كل جولة ليبقى العمل ممكناً."',
  ],
  'c-change-control': [
    'Client: "It is a small change." You: "Small changes are welcome; the note states the hours so the timeline stays honest."',
    'العميل: "إنه تغيير صغير." أنت: "التغييرات الصغيرة مرحّب بها؛ والملاحظة تذكر الساعات ليبقى الجدول صادقاً."',
  ],
  'c-client-duties': [
    'Client: "Why do you need my content by a date?" You: "Because a late brief moves the delivery date, and I would rather move it on paper."',
    'العميل: "لماذا تحتاج محتواي بتاريخ؟" أنت: "لأن الموجز المتأخر يؤخر التسليم، وأفضّل تأخيره على الورق."',
  ],
  'c-approval': [
    'Client: "We will approve when we are ready." You: "Take the days you need; after that the silence counts as approval, as written."',
    'العميل: "سنعتمد حين نكون جاهزين." أنت: "خذ الأيام التي تحتاجها؛ وبعدها يُعد الصمت اعتماداً كما هو مكتوب."',
  ],
  'c-ip-transfer': [
    'Client: "We own everything from day one." You: "Ownership transfers on final payment, which protects us both from a half-finished project."',
    'العميل: "نملك كل شيء من اليوم الأول." أنت: "الملكية تنتقل عند السداد النهائي، وهذا يحمي الطرفين من مشروع نصف منجز."',
  ],
  'c-ip-tools': [
    'Client: "That includes your own framework." You: "My pre-existing tools stay mine and are licensed to you; the new work is yours."',
    'العميل: "وهذا يشمل إطارك الخاص." أنت: "أدواتي السابقة تبقى لي وتُرخّص لك، والعمل الجديد لك."',
  ],
  'c-portfolio': [
    'Client: "You cannot show this to anyone." You: "I will keep it private until you launch, then show it without your data."',
    'العميل: "لا تعرض هذا لأحد." أنت: "سأبقيه خاصاً حتى إطلاقكم، ثم أعرضه دون بياناتكم."',
  ],
  'c-third-party-assets': [
    'Client: "Use whatever images you find." You: "I will use licensed assets only, and name the licence in the handover."',
    'العميل: "استخدم أي صور تجدها." أنت: "سأستخدم أصولاً مرخّصة فقط، وأذكر الترخيص عند التسليم."',
  ],
  'c-confidentiality': [
    'Client: "Why so formal?" You: "It protects your information as much as mine, and it has an end date."',
    'العميل: "لماذا كل هذه الرسمية؟" أنت: "يحمي معلوماتكم كما يحمي معلوماتي، وله تاريخ انتهاء."',
  ],
  'c-publicity': [
    'Client: "Do not mention us at all." You: "Agreed; I will ask before naming you anywhere, and the default is silence."',
    'العميل: "لا تذكرنا إطلاقاً." أنت: "متفق؛ سأسأل قبل ذكر اسمكم في أي مكان، والأصل هو الصمت."',
  ],
  'c-termination-convenience': [
    'Client: "We want to be able to stop anytime." You: "You can, with the days of notice stated and the work to date paid."',
    'العميل: "نريد التوقف في أي وقت." أنت: "يمكنكم، بإشعار بالأيام المذكورة وسداد العمل المنجز."',
  ],
  'c-kill-fee': [
    'Client: "Why pay if we cancel?" You: "Because the days are held for you and cannot be sold twice."',
    'العميل: "لماذا ندفع إن ألغينا؟" أنت: "لأن الأيام محجوزة لكم ولا يمكن بيعها مرتين."',
  ],
  'c-termination-cause': [
    'Client: "What counts as cause?" You: "Non-payment, or a breach left unfixed after a written notice."',
    'العميل: "ما الذي يعد سبباً؟" أنت: "عدم السداد، أو إخلال لم يُصلح بعد إشعار كتابي."',
  ],
  'c-handover': [
    'Client: "Send everything as you go." You: "Final files are handed over on payment; working files are available during the project."',
    'العميل: "أرسل كل شيء أولاً بأول." أنت: "الملفات النهائية تُسلّم عند السداد، وملفات العمل متاحة خلال المشروع."',
  ],
  'c-originality': [
    'Client: "Make sure it is unique." You: "It is original work, and I state plainly what I reused from my own library."',
    'العميل: "تأكد أنه فريد." أنت: "العمل أصلي، وأذكر بوضوح ما أعدت استخدامه من مكتبتي."',
  ],
  'c-liability-cap': [
    'Client: "You should be liable for everything." You: "Liability is capped at the fee, which is what any insurer would expect."',
    'العميل: "يجب أن تتحمل كل شيء." أنت: "المسؤولية محدودة بقيمة الأجر، وهو ما يتوقعه أي مؤمّن."',
  ],
  'c-force-majeure': [
    'Client: "That will never happen." You: "It is one paragraph, and it is what stops a delay becoming a breach."',
    'العميل: "هذا لن يحدث أبداً." أنت: "فقرة واحدة، وهي ما يمنع تحول التأخير إلى إخلال."',
  ],
  'c-independent': [
    'Client: "You are part of the team." You: "I work as an independent contractor: my hours, my tools, and this fee."',
    'العميل: "أنت جزء من الفريق." أنت: "أعمل متعاقداً مستقلاً: ساعاتي وأدواتي وهذا الأجر."',
  ],
  'c-exclusivity': [
    'Client: "You cannot work for anyone else." You: "Exclusivity is available, and it is priced, because it removes other work."',
    'العميل: "لا تعمل لغيرنا." أنت: "الحصرية متاحة ومسعّرة، لأنها تُلغي أعمالاً أخرى."',
  ],
  'c-governing-law': [
    'Client: "Our courts, obviously." You: "Either is workable; I am asking that it is named now rather than after a dispute."',
    'العميل: "محاكمنا بالطبع." أنت: "أي الخيارين ممكن؛ أطلب فقط تسميته الآن لا بعد نزاع."',
  ],
  'c-dispute-steps': [
    'Client: "We will just sue." You: "A short talk between us first costs a week and usually saves the case."',
    'العميل: "سنقاضي مباشرة." أنت: "حديث قصير بيننا أولاً يكلف أسبوعاً ويوفر القضية عادةً."',
  ],
  'c-notices': [
    'Client: "Email is enough." You: "Email to the addresses in the contract is exactly what this clause says."',
    'العميل: "البريد الإلكتروني يكفي." أنت: "البريد إلى العناوين المذكورة في العقد هو نص هذا البند تماماً."',
  ],
  'c-whole-agreement': [
    'Client: "But you promised on the call." You: "If it was promised, it belongs in writing here, and I will add it."',
    'العميل: "لكنك وعدت في المكالمة." أنت: "إن كان وعداً فمكانه هنا كتابةً، وسأضيفه."',
  ],
  'c-change-order': [
    'Client: "Just add it, we will sort the money later." You: "Later is what this clause prevents: one line, one price, then I start."',
    'العميل: "أضفه فقط، وسنحل المال لاحقاً." أنت: "لاحقاً هو ما يمنعه هذا البند: سطر واحد وسعر واحد ثم أبدأ."',
  ],
  'c-late-payment-interest': [
    'Client: "Interest is aggressive." You: "It starts after the due date and it stops the day the invoice is paid."',
    'العميل: "الفائدة عدوانية." أنت: "تبدأ بعد تاريخ الاستحقاق وتتوقف يوم سداد الفاتورة."',
  ],
  'c-taxes': [
    'Client: "The fee includes VAT." You: "The fee is exclusive of tax; I will show the rate on the invoice."',
    'العميل: "الأجر يشمل الضريبة." أنت: "الأجر لا يشمل الضريبة، وسأظهر النسبة على الفاتورة."',
  ],
  'c-warranty': [
    'Client: "Fix anything, forever." You: "Thirty days for genuine defects; after that, changes are quoted."',
    'العميل: "أصلح أي شيء إلى الأبد." أنت: "ثلاثون يوماً للعيوب الحقيقية، وبعدها تُسعّر التغييرات."',
  ],
  'c-subcontract': [
    'Client: "No one else touches this." You: "Then it is only me, and the timeline reflects that; if I need help, I will ask first."',
    'العميل: "لا يلمس هذا أحد غيرك." أنت: "إذن أنا وحدي، والجدول يعكس ذلك؛ وإن احتجت مساعدة سأسأل أولاً."',
  ],
  'c-client-data': [
    'Client: "Delete nothing until we say." You: "I will keep it while the project runs, then delete within thirty days unless you say otherwise in writing."',
    'العميل: "لا تحذف شيئاً حتى نقول." أنت: "سأحفظها خلال المشروع ثم أحذف خلال ثلاثين يوماً إلا إن قلتم كتابةً غير ذلك."',
  ],
  'c-currency': [
    'Client: "We pay in our currency." You: "Fine, with the invoice amount fixed at the rate on the invoice date."',
    'العميل: "ندفع بعملتنا." أنت: "لا مشكلة، مع تثبيت مبلغ الفاتورة بسعر الصرف في تاريخها."',
  ],
  'c-accessibility-target': [
    'Client: "Just make the site accessible." You: "Accessible against which standard, on which pages? I test against WCAG 2.2 AA on the pages in the schedule, and the report says what it covered."',
    'العميل: "اجعل الموقع قابلاً للوصول فقط." أنت: "قابلاً للوصول وفق أي معيار وعلى أي صفحات؟ أختبر وفق معيار WCAG المستوى AA على الصفحات المدرجة، والتقرير يوضح ما غطّاه."',
  ],
  'c-account-ownership': [
    'Client: "You keep the hosting, it is easier." You: "It is easier until we part ways. Open it in your name and I will work as an admin; I will set it up with you."',
    'العميل: "أبقِ الاستضافة عندك، هذا أسهل." أنت: "أسهل حتى نفترق. افتحها باسمك وسأعمل كمدير، وسأجهزها معك."',
  ],
  'c-credentials': [
    'Client: "I will just send the password on WhatsApp." You: "Please send it through this password-manager link instead, and keep the two-factor code on your own phone."',
    'العميل: "سأرسل كلمة المرور على واتساب." أنت: "أرسلها عبر رابط مدير كلمات المرور هذا، وأبقِ رمز التحقق على هاتفك."',
  ],
  'c-platform-change': [
    'Client: "You built it, so you fix it when the platform changes." You: "I will fix it, and the clause says that is new work: the platform changed its rules, not the deliverable."',
    'العميل: "أنت بنيته، فأصلحه حين تتغير المنصة." أنت: "سأصلحه، والبند يقول إن ذلك عمل جديد: المنصة غيّرت قواعدها لا المخرج."',
  ],
  'c-regulated-claims': [
    'Client: "You are the expert, check that the claim is legal." You: "I will flag anything that looks unsupported, and the clause keeps the legal sign-off with you."',
    'العميل: "أنت الخبير، تحقق من قانونية الادعاء." أنت: "سأنبّه إلى أي عبارة تبدو غير مدعومة، والبند يبقي الاعتماد القانوني عندك."',
  ],
  'c-insurance': [
    'Client: "Our procurement needs you to carry a million in cover." You: "Happy to look at it; that cover is a cost I price into the fee, and I will send the certificate once it is in place."',
    'العميل: "قسم المشتريات يطلب تغطية بمليون." أنت: "سأدرسها؛ هذه التغطية كلفة أضعها في الأجر، وأرسل الشهادة بعد ترتيبها."',
  ],

};
