import '../models.dart';

/// Twenty more clauses, same shape as the first set: what it means, when to
/// insist, the wording to paste. Pushback lines live in [morePushbacks].
const List<Clause> moreClauses = [
  Clause(
    id: 'c-advance-retainer',
    groupId: 'payment',
    titleEn: 'Retainer paid in advance',
    titleAr: 'أجر شهري مدفوع مقدماً',
    plainEn:
        'The monthly fee is paid at the start of the month, not the end. You are reserving your time, so the money comes first.',
    plainAr:
        'يُدفع الأجر الشهري في بداية الشهر لا في نهايته. أنت تحجز وقتك، فيأتي المال أولاً.',
    useEn:
        'Any ongoing monthly arrangement: support plans, social media, assistants, regular writing.',
    useAr:
        'أي ترتيب شهري مستمر: خطط الدعم، التواصل الاجتماعي، المساعدة، الكتابة الدورية.',
    textEn:
        'The monthly fee is invoiced on the first day of each month and is payable {{terms}}. Work for a month starts when that month\'s invoice is paid.',
    textAr:
        'يُفوتر الأجر الشهري في اليوم الأول من كل شهر ويُدفع {{terms}}. ويبدأ عمل الشهر عند دفع فاتورة ذلك الشهر.',
  ),
  Clause(
    id: 'c-rush-fee',
    groupId: 'payment',
    titleEn: 'Rush fee',
    titleAr: 'رسوم الاستعجال',
    plainEn:
        'A faster delivery than normal costs more, because you move other work aside. The surcharge is agreed before you start.',
    plainAr:
        'التسليم الأسرع من المعتاد يكلف أكثر، لأنك تؤجل أعمالاً أخرى. وتُتفق الزيادة قبل البدء.',
    useEn:
        'Whenever a client asks for a deadline well inside your normal turnaround.',
    useAr:
        'كلما طلب العميل موعداً أقرب كثيراً من مدة تسليمك المعتادة.',
    textEn:
        'If the Client asks for delivery sooner than the Freelancer\'s standard time, a rush fee of 25% of the affected fee applies. The fee and the new date are confirmed in writing before the work starts.',
    textAr:
        'إذا طلب العميل التسليم أبكر من مدة المستقل المعتادة تُضاف رسوم استعجال بنسبة 25 بالمئة من الأجر المتأثر. وتُؤكَّد الرسوم والموعد الجديد كتابةً قبل بدء العمل.',
  ),
  Clause(
    id: 'c-disputed-invoice',
    groupId: 'payment',
    titleEn: 'Disputed invoices',
    titleAr: 'الفواتير المعترض عليها',
    plainEn:
        'If the client disagrees with part of an invoice, they pay the part they accept and tell you about the rest in writing, within a set time.',
    plainAr:
        'إذا اعترض العميل على جزء من الفاتورة فإنه يدفع الجزء المقبول ويخبرك كتابةً بالباقي خلال مدة محددة.',
    useEn:
        'Larger invoices, or clients with an accounts department that tends to hold the whole amount for one line.',
    useAr:
        'الفواتير الكبيرة، أو العملاء الذين يوقف قسم الحسابات لديهم المبلغ كله بسبب بند واحد.',
    textEn:
        'If the Client disputes part of an invoice, the Client will pay the undisputed part by the due date and tell the Freelancer in writing, within seven days of receiving the invoice, which part is disputed and why. The sides will then try to settle the disputed part within 14 days.',
    textAr:
        'إذا اعترض العميل على جزء من الفاتورة، دفع الجزء غير المعترض عليه في موعد الاستحقاق وأخبر المستقل كتابةً، خلال سبعة أيام من استلام الفاتورة، بالجزء المعترض عليه وسببه. ثم يحاول الطرفان تسوية الجزء المعترض عليه خلال 14 يوماً.',
  ),
  Clause(
    id: 'c-source-files',
    groupId: 'ip',
    titleEn: 'Source and working files',
    titleAr: 'الملفات المصدرية وملفات العمل',
    plainEn:
        'The client gets the finished files. The editable originals are yours unless the client buys them. Say so before it becomes an argument.',
    plainAr:
        'يحصل العميل على الملفات النهائية. أما الملفات الأصلية القابلة للتعديل فهي لك ما لم يشترها العميل. قل ذلك قبل أن يصبح خلافاً.',
    useEn:
        'Design, video, audio and illustration work, where the editable file is worth far more than the export.',
    useAr:
        'أعمال التصميم والفيديو والصوت والرسم، حيث يساوي الملف القابل للتعديل أكثر بكثير من النسخة المصدَّرة.',
    textEn:
        'The Client receives the final files in the formats listed in the brief. Source and working files stay with the Freelancer. The Freelancer will supply them for an extra fee agreed in writing.',
    textAr:
        'يتسلم العميل الملفات النهائية بالصيغ المذكورة في التوجيهات. وتبقى الملفات المصدرية وملفات العمل لدى المستقل، ويسلّمها مقابل رسوم إضافية يُتفق عليها كتابةً.',
  ),
  Clause(
    id: 'c-ai-tools',
    groupId: 'ip',
    titleEn: 'Use of AI tools',
    titleAr: 'استخدام أدوات الذكاء الاصطناعي',
    plainEn:
        'Say plainly whether you use AI tools, for what, and what happens to the client\'s material when you do. Clients now ask, and silence looks like hiding.',
    plainAr:
        'قل بوضوح هل تستخدم أدوات الذكاء الاصطناعي، ولأي غرض، وماذا يحدث لمواد العميل حين تفعل. العملاء يسألون الآن، والصمت يبدو إخفاءً.',
    useEn:
        'Any work involving writing, images, code or translation, and any client who handles private or regulated information.',
    useAr:
        'أي عمل يتضمن كتابة أو صوراً أو شيفرة أو ترجمة، وأي عميل يتعامل مع معلومات خاصة أو منظمة.',
    textEn:
        'The Freelancer may use software tools, including AI tools, to help produce the Work, and remains fully responsible for the final result. The Freelancer will not enter the Client\'s confidential material into any tool that keeps it or uses it for training. The Client may ask in writing for no AI tools to be used on a particular part of the Work.',
    textAr:
        'يجوز للمستقل استخدام أدوات برمجية، بما فيها أدوات الذكاء الاصطناعي، للمساعدة في إنتاج العمل، ويبقى مسؤولاً مسؤولية كاملة عن النتيجة النهائية. ولا يُدخل المستقل مواد العميل السرية في أي أداة تحتفظ بها أو تستخدمها للتدريب. ويجوز للعميل أن يطلب كتابةً عدم استخدام هذه الأدوات في جزء معين من العمل.',
  ),
  Clause(
    id: 'c-credit',
    groupId: 'ip',
    titleEn: 'Credit and attribution',
    titleAr: 'ذكر الاسم والإشارة',
    plainEn:
        'Where your name appears with the work, how, and what happens when the client does not want it. A named credit is free marketing.',
    plainAr:
        'أين يظهر اسمك مع العمل، وكيف، وماذا يحدث إذا لم يرغب العميل. ذكر الاسم تسويق مجاني.',
    useEn:
        'Writing, photography, design, music, code and anything the public will see.',
    useAr:
        'الكتابة والتصوير والتصميم والموسيقى والشيفرة وكل ما يراه الناس.',
    textEn:
        'The Client will credit the Freelancer as the creator in the way agreed in the brief, wherever the Work is published. If the Client prefers no credit, the Client will tell the Freelancer in writing before publication.',
    textAr:
        'يذكر العميل اسم المستقل كمبدع للعمل بالطريقة المتفق عليها في التوجيهات حيثما نُشر العمل. وإذا فضّل العميل عدم ذكر الاسم أخبر المستقل كتابةً قبل النشر.',
  ),
  Clause(
    id: 'c-scope-exclusions',
    groupId: 'scope',
    titleEn: 'What is not included',
    titleAr: 'ما لا يشمله العمل',
    plainEn:
        'A short list of things people usually assume are included and are not: hosting, stock images, copywriting, training, translation.',
    plainAr:
        'قائمة قصيرة بأشياء يفترض الناس عادةً أنها مشمولة وهي ليست كذلك: الاستضافة، الصور، كتابة النصوص، التدريب، الترجمة.',
    useEn:
        'Every project. Name the two or three items that clients most often assume for your kind of work.',
    useAr:
        'في كل مشروع. اذكر العنصرين أو الثلاثة التي يفترضها العملاء غالباً في نوع عملك.',
    textEn:
        'The following are not included in the fee unless listed in the scope: hosting and domain costs, stock images and fonts, written content, training, translation and ongoing support. The Freelancer will quote any of these on request.',
    textAr:
        'لا تدخل الأمور التالية في الأجر ما لم تُذكر في النطاق: تكاليف الاستضافة والنطاق، والصور والخطوط، والمحتوى المكتوب، والتدريب، والترجمة، والدعم المستمر. ويسعّر المستقل أياً منها عند الطلب.',
  ),
  Clause(
    id: 'c-feedback-window',
    groupId: 'scope',
    titleEn: 'Feedback in one batch',
    titleAr: 'الملاحظات دفعة واحدة',
    plainEn:
        'The client sends one combined list of changes per round, from one person. It stops the trickle of small requests that eats your week.',
    plainAr:
        'يرسل العميل قائمة تغييرات واحدة مجمّعة في كل جولة من شخص واحد. وهذا يوقف سيل الطلبات الصغيرة التي تستهلك أسبوعك.',
    useEn:
        'Projects with more than one person on the client side, or a client who replies a line at a time.',
    useAr:
        'المشاريع التي فيها أكثر من شخص من جهة العميل، أو عميل يرد سطراً بعد سطر.',
    textEn:
        'The Client will name one person to give feedback. Feedback for each round is sent as one combined list. Changes sent in separate pieces may be treated as separate rounds.',
    textAr:
        'يسمّي العميل شخصاً واحداً يقدّم الملاحظات. وتُرسل ملاحظات كل جولة في قائمة واحدة مجمّعة. والتغييرات المرسلة قطعاً متفرقة قد تُعامل كجولات منفصلة.',
  ),
  Clause(
    id: 'c-availability',
    groupId: 'relation',
    titleEn: 'Working hours and response times',
    titleAr: 'ساعات العمل وأوقات الرد',
    plainEn:
        'When you answer and when you do not. It protects your evenings and tells the client what a normal reply time looks like.',
    plainAr:
        'متى ترد ومتى لا ترد. يحمي أمسياتك ويخبر العميل ما هو وقت الرد المعتاد.',
    useEn:
        'Retainers, long projects and any client who writes late at night or on weekends.',
    useAr:
        'الاتفاقات الشهرية والمشاريع الطويلة وأي عميل يكتب في الليل أو في عطلة نهاية الأسبوع.',
    textEn:
        'The Freelancer works on working days during the agreed hours and replies to messages within one working day. Urgent work outside those hours is only done if agreed first and may be charged at a higher rate.',
    textAr:
        'يعمل المستقل في أيام العمل خلال الساعات المتفق عليها ويرد على الرسائل خلال يوم عمل. ولا يُنجز العمل العاجل خارج هذه الساعات إلا باتفاق مسبق وقد يُحاسَب بسعر أعلى.',
  ),
  Clause(
    id: 'c-non-solicit',
    groupId: 'relation',
    titleEn: 'No hiring away',
    titleAr: 'عدم استقطاب الفريق',
    plainEn:
        'If you bring in a colleague or a subcontractor, the client does not hire them directly to cut you out. A fair clause is short and has a time limit.',
    plainAr:
        'إذا أحضرت زميلاً أو متعاقداً من الباطن، فلا يوظفه العميل مباشرة لتجاوزك. والبند العادل قصير وله مدة محددة.',
    useEn:
        'When you introduce other people from your network to a client.',
    useAr:
        'حين تعرّف العميل بأشخاص من شبكتك.',
    textEn:
        'For 12 months after this agreement ends, the Client will not hire or contract directly with any person the Freelancer introduced for this project without paying the Freelancer a finder\'s fee equal to one month of that person\'s agreed rate.',
    textAr:
        'لمدة 12 شهراً بعد انتهاء هذا العقد لا يوظف العميل ولا يتعاقد مباشرة مع أي شخص عرّفه المستقل بهذا المشروع دون أن يدفع للمستقل رسوم تعريف تعادل شهراً من أجر ذلك الشخص المتفق عليه.',
  ),
  Clause(
    id: 'c-personal-data',
    groupId: 'confidential',
    titleEn: 'Personal data',
    titleAr: 'البيانات الشخصية',
    plainEn:
        'If you will touch the personal data of the client\'s customers, say who is responsible for it and that you will only use it for the job.',
    plainAr:
        'إذا كنت ستتعامل مع بيانات شخصية لعملاء العميل، فاذكر من المسؤول عنها وأنك لن تستخدمها إلا في العمل.',
    useEn:
        'Websites with forms, shops, mailing lists, apps, support work and anything with customer records.',
    useAr:
        'المواقع التي فيها نماذج ومتاجر وقوائم بريدية وتطبيقات وأعمال الدعم وأي عمل فيه سجلات عملاء.',
    textEn:
        'If the Freelancer has access to personal data held by the Client, the Freelancer will use it only to do the Work, will keep it secure, will not share it with anyone else, and will delete or return it when the Work ends. The Client is responsible for having the right to share the data with the Freelancer.',
    textAr:
        'إذا اطلع المستقل على بيانات شخصية يحتفظ بها العميل، فلن يستخدمها إلا لتنفيذ العمل، وسيحفظها بأمان، ولن يشاركها مع أحد، وسيحذفها أو يعيدها عند انتهاء العمل. والعميل مسؤول عن امتلاكه الحق في مشاركة البيانات مع المستقل.',
  ),
  Clause(
    id: 'c-return-materials',
    groupId: 'confidential',
    titleEn: 'Return or delete materials',
    titleAr: 'إعادة المواد أو حذفها',
    plainEn:
        'When the job ends, the client\'s files and logins go back or are deleted. It closes a loose end and makes the client feel safe.',
    plainAr:
        'حين ينتهي العمل تُعاد ملفات العميل وبيانات دخوله أو تُحذف. يغلق ذلك طرفاً مفتوحاً ويجعل العميل مطمئناً.',
    useEn:
        'Any job where you hold client files, accounts or passwords.',
    useAr:
        'أي عمل تحتفظ فيه بملفات العميل أو حساباته أو كلمات مروره.',
    textEn:
        'Within 30 days after this agreement ends, the Freelancer will return or delete the Client\'s materials and logins, except copies the Freelancer must keep by law or for accounting.',
    textAr:
        'خلال 30 يوماً من انتهاء هذا العقد يعيد المستقل مواد العميل وبيانات دخوله أو يحذفها، باستثناء النسخ التي يجب عليه الاحتفاظ بها قانوناً أو لأغراض المحاسبة.',
  ),
  Clause(
    id: 'c-survival',
    groupId: 'ending',
    titleEn: 'What survives the end',
    titleAr: 'ما يبقى بعد الانتهاء',
    plainEn:
        'Some promises must outlive the contract: payment, ownership, confidentiality, liability. Say which, so ending the job does not end them.',
    plainAr:
        'بعض الوعود يجب أن تبقى بعد العقد: الدفع والملكية والسرية والمسؤولية. اذكرها حتى لا ينهيها إنهاء العمل.',
    useEn:
        'Every contract. It costs one sentence.',
    useAr:
        'في كل عقد. وتكلفتها جملة واحدة.',
    textEn:
        'The terms on payment, ownership, confidentiality, liability and law continue after this agreement ends.',
    textAr:
        'تستمر أحكام الدفع والملكية والسرية والمسؤولية والقانون سارية بعد انتهاء هذا العقد.',
  ),
  Clause(
    id: 'c-refund',
    groupId: 'ending',
    titleEn: 'Refund policy',
    titleAr: 'سياسة الاسترداد',
    plainEn:
        'Say what is refundable and what is not, and when. A clear policy stops a bad week from turning into a chargeback.',
    plainAr:
        'قل ما الذي يُسترد وما الذي لا يُسترد ومتى. السياسة الواضحة تمنع أسبوعاً سيئاً من أن يتحول إلى نزاع على الدفع.',
    useEn:
        'Digital work, coaching, packages and anything paid in advance.',
    useAr:
        'الأعمال الرقمية والتدريب والباقات وكل ما يُدفع مقدماً.',
    textEn:
        'The deposit is not refundable once work has started. Fees for work not yet started are refunded in full if the Client cancels before work begins. Fees for work already delivered are not refundable, except where the Freelancer fails to deliver what was agreed and cannot fix it.',
    textAr:
        'لا تُسترد الدفعة المقدمة بعد بدء العمل. وتُرد الرسوم عن عمل لم يبدأ كاملة إذا ألغى العميل قبل البدء. ولا تُسترد الرسوم عن عمل سُلّم، إلا إذا عجز المستقل عن تسليم ما اتُّفق عليه ولم يستطع إصلاحه.',
  ),
  Clause(
    id: 'c-client-materials',
    groupId: 'risk',
    titleEn: 'Client responsible for supplied material',
    titleAr: 'مسؤولية العميل عن المواد التي يقدمها',
    plainEn:
        'If the client gives you a logo, text or photo they had no right to use, the problem is theirs, not yours.',
    plainAr:
        'إذا أعطاك العميل شعاراً أو نصاً أو صورة لم يكن له حق استخدامها، فالمشكلة مشكلته لا مشكلتك.',
    useEn:
        'Whenever the client supplies images, text, music, brand assets or data.',
    useAr:
        'كلما قدّم العميل صوراً أو نصوصاً أو موسيقى أو أصولاً للعلامة أو بيانات.',
    textEn:
        'The Client confirms that they own or have the right to use all material they give the Freelancer. The Client will cover the Freelancer\'s reasonable costs if anyone claims that the material infringes their rights.',
    textAr:
        'يؤكد العميل أنه يملك كل مادة يقدمها للمستقل أو يحق له استخدامها. ويتحمل العميل التكاليف المعقولة للمستقل إذا ادعى أحد أن المادة تنتهك حقوقه.',
  ),
  Clause(
    id: 'c-no-advice',
    groupId: 'risk',
    titleEn: 'Not professional advice',
    titleAr: 'ليست استشارة مهنية',
    plainEn:
        'Your work is not legal, tax, medical or financial advice unless that is what you are hired to give. It keeps your service from being read as more than it is.',
    plainAr:
        'عملك ليس استشارة قانونية أو ضريبية أو طبية أو مالية إلا إذا كان هذا ما استُؤجرت لتقديمه. وهذا يمنع قراءة خدمتك على أنها أكثر مما هي.',
    useEn:
        'Consulting, coaching, writing and research that touch on health, money or law.',
    useAr:
        'الاستشارات والتدريب والكتابة والبحث التي تمس الصحة أو المال أو القانون.',
    textEn:
        'The Work is not legal, tax, medical or financial advice. The Client should ask a qualified professional before relying on it for a decision in those areas.',
    textAr:
        'العمل ليس استشارة قانونية أو ضريبية أو طبية أو مالية. وعلى العميل أن يسأل مختصاً مؤهلاً قبل الاعتماد عليه في قرار في هذه المجالات.',
  ),
  Clause(
    id: 'c-no-guarantee',
    groupId: 'risk',
    titleEn: 'No guaranteed results',
    titleAr: 'لا ضمان للنتائج',
    plainEn:
        'You promise skill and care, not sales, rankings, followers or grades. Say so before the client expects a number you do not control.',
    plainAr:
        'تعد بالمهارة والعناية، لا بالمبيعات أو الترتيب أو المتابعين أو الدرجات. قل ذلك قبل أن يتوقع العميل رقماً لا تتحكم فيه.',
    useEn:
        'Marketing, SEO, coaching, tutoring, sales support and anything judged by an outcome other people decide.',
    useAr:
        'التسويق وتحسين محركات البحث والتدريب والدروس ودعم المبيعات وكل ما يُحكم عليه بنتيجة يقررها آخرون.',
    textEn:
        'The Freelancer will do the Work with reasonable skill and care. The Freelancer does not guarantee a particular result, such as sales, rankings, traffic, grades or income.',
    textAr:
        'ينفذ المستقل العمل بمهارة وعناية معقولتين. ولا يضمن نتيجة بعينها، مثل المبيعات أو الترتيب أو الزيارات أو الدرجات أو الدخل.',
  ),
  Clause(
    id: 'c-e-signature',
    groupId: 'law',
    titleEn: 'Signing by email or e-signature',
    titleAr: 'التوقيع بالبريد أو التوقيع الإلكتروني',
    plainEn:
        'A clear reply by email, or an electronic signature, counts as signing. Nobody has to print, sign and scan.',
    plainAr:
        'الرد الواضح بالبريد الإلكتروني أو التوقيع الإلكتروني يُعدّ توقيعاً. ولا يحتاج أحد إلى الطباعة والتوقيع والمسح.',
    useEn:
        'Every contract with a client in another city or country.',
    useAr:
        'كل عقد مع عميل في مدينة أو بلد آخر.',
    textEn:
        'This agreement may be signed electronically, and a clear written acceptance by email is as valid as a signature on paper. Signed copies in separate files together make one agreement.',
    textAr:
        'يجوز توقيع هذا العقد إلكترونياً، والقبول الكتابي الواضح بالبريد الإلكتروني له قوة التوقيع على الورق. والنسخ الموقعة في ملفات منفصلة تُشكّل معاً اتفاقاً واحداً.',
  ),
  Clause(
    id: 'c-language',
    groupId: 'law',
    titleEn: 'Which language wins',
    titleAr: 'أي لغة تُعتمد',
    plainEn:
        'If the contract exists in two languages, say which one decides when they differ. Without it, a dispute starts with an argument about translation.',
    plainAr:
        'إذا كان العقد بلغتين، فاذكر أيهما يُعتمد عند الاختلاف. وبدونها يبدأ النزاع بجدال حول الترجمة.',
    useEn:
        'Any bilingual contract, and any client who works in a language that is not yours.',
    useAr:
        'أي عقد بلغتين، وأي عميل يعمل بلغة غير لغتك.',
    textEn:
        'This agreement is written in two languages. If the two versions differ, the English version is the one that decides.',
    textAr:
        'كُتب هذا العقد بلغتين. وإذا اختلفت النسختان فالنسخة التي تُعتمد هي النسخة الإنجليزية.',
  ),
  Clause(
    id: 'c-severability',
    groupId: 'law',
    titleEn: 'If one part fails',
    titleAr: 'إذا سقط بند',
    plainEn:
        'If a court finds one clause unenforceable, the rest of the contract stays. One bad sentence does not undo the deal.',
    plainAr:
        'إذا وجدت المحكمة أن بنداً واحداً غير قابل للتنفيذ، يبقى باقي العقد. جملة سيئة واحدة لا تلغي الاتفاق.',
    useEn:
        'Every contract. It is boilerplate that earns its place the one time it matters.',
    useAr:
        'في كل عقد. إنه بند شكلي يثبت قيمته في المرة الوحيدة التي يلزم فيها.',
    textEn:
        'If any part of this agreement is found to be invalid or unenforceable, the rest of the agreement stays in force.',
    textAr:
        'إذا ثبت أن أي جزء من هذا العقد باطل أو غير قابل للتنفيذ، يظل باقي العقد ساري المفعول.',
  ),
  Clause(
    id: 'c-assignment',
    groupId: 'law',
    titleEn: 'No handing the contract on',
    titleAr: 'عدم نقل العقد للغير',
    plainEn:
        'Neither side can pass the contract to someone else without the other\'s agreement. You chose this client; you stay with them, and they with you.',
    plainAr:
        'لا يجوز لأي طرف نقل العقد إلى شخص آخر دون موافقة الطرف الآخر. أنت اخترت هذا العميل، وتبقى معه ويبقى معك.',
    useEn:
        'Clients that might be sold, merged, or want to pass your work to another company.',
    useAr:
        'العملاء الذين قد يُباعون أو يندمجون أو يريدون تمرير عملك إلى شركة أخرى.',
    textEn:
        'Neither party may transfer this agreement or any right under it to anyone else without the written agreement of the other party. The Freelancer\'s right to be paid for work already done is not affected.',
    textAr:
        'لا يجوز لأي طرف نقل هذا العقد أو أي حق بموجبه إلى أي شخص آخر دون موافقة كتابية من الطرف الآخر. ولا يتأثر حق المستقل في أجر العمل المنجز.',
  ),
  Clause(
    id: 'c-accessibility-target',
    groupId: 'scope',
    titleEn: 'Accessibility target and test basis',
    titleAr: 'هدف الوصول وأساس الاختبار',
    plainEn:
        'Names the standard you are testing against, the pages you are testing, and how you test. Without it, "accessible" means whatever the client decides at the end.',
    plainAr:
        'يحدد المعيار الذي تختبر وفقه، والصفحات التي تختبرها، وطريقة الاختبار. وبدونه يصبح "قابل للوصول" ما يقرره العميل في النهاية.',
    useEn:
        'Any accessibility audit, or any build where accessibility is part of the promise. Name the pages and the standard, and list the exceptions.',
    useAr:
        'في أي تدقيق وصول، أو أي بناء يكون الوصول فيه جزءاً من الوعد. سمِّ الصفحات والمعيار، واسرد الاستثناءات.',
    textEn:
        'The Work will be tested against WCAG 2.2 Level AA on the pages listed in the schedule, using automated checks on every page and manual keyboard, focus-order and screen-reader passes on the templates named there. Issues found outside those pages, in third-party embeds, or in content added after delivery are outside this target. The report states which pages were tested by hand.',
    textAr:
        'يُختبر العمل وفق معيار WCAG 2.2 المستوى AA على الصفحات المذكورة في الجدول، بفحوص آلية لكل صفحة وفحص يدوي بلوحة المفاتيح وترتيب التركيز وقارئ الشاشة على القوالب المحددة فيه. وما يُكتشف خارج تلك الصفحات، أو في مكوّنات مدمجة من الغير، أو في محتوى يُضاف بعد التسليم، خارج هذا الهدف. ويوضّح التقرير أي الصفحات فُحصت يدوياً.',
  ),
  Clause(
    id: 'c-account-ownership',
    groupId: 'ip',
    titleEn: 'The client owns the accounts',
    titleAr: 'العميل يملك الحسابات',
    plainEn:
        'Domains, hosting, analytics, ad accounts and social profiles belong to the client, even when you opened them. You get admin access, not the only key.',
    plainAr:
        'النطاق والاستضافة والتحليلات وحسابات الإعلان والملفات الاجتماعية ملك للعميل، ولو فتحتها أنت. وتأخذ وصول مدير، لا المفتاح الوحيد.',
    useEn:
        'Every project with a domain, a hosting account, an ad account or a client profile. The moment you are the sole owner, leaving becomes a hostage negotiation.',
    useAr:
        'في كل مشروع فيه نطاق أو استضافة أو حساب إعلان أو ملف عميل. فبمجرد أن تكون المالك الوحيد يصبح الخروج تفاوضاً على رهينة.',
    textEn:
        'All domains, hosting, email, analytics, advertising and social accounts used for the Work are owned by the Client and registered in the Client\'s name. Where an account was opened in the Freelancer\'s name, ownership is transferred to the Client on request. The Freelancer holds delegated administrator access only and removes that access within five working days of the end of the engagement.',
    textAr:
        'جميع النطاقات والاستضافة والبريد والتحليلات والإعلانات والحسابات الاجتماعية المستخدمة في العمل مملوكة للعميل ومسجلة باسمه. وإذا فُتح حساب باسم المستقل، تُنقل ملكيته إلى العميل عند الطلب. ولا يحمل المستقل إلا وصول مدير مفوّض، ويزيله خلال خمسة أيام عمل من انتهاء التعاقد.',
  ),
  Clause(
    id: 'c-credentials',
    groupId: 'confidential',
    titleEn: 'Passwords, access and second factors',
    titleAr: 'كلمات المرور والوصول والتحقق الثاني',
    plainEn:
        'How logins are shared, and who holds the second factor. It keeps a client password out of a chat thread and out of your phone when the work ends.',
    plainAr:
        'كيف تُشارك بيانات الدخول، ومن يحمل التحقق الثاني. يبقي كلمة مرور العميل خارج المحادثات وخارج هاتفك بعد انتهاء العمل.',
    useEn:
        'Any access to a client system: hosting, CMS, ad account, email, CRM. Also protects you: a client password in your inbox is a liability you did not ask for.',
    useAr:
        'أي وصول إلى نظام العميل: الاستضافة أو نظام المحتوى أو حساب الإعلان أو البريد أو إدارة العملاء. ويحميك أيضاً: كلمة مرور عميل في بريدك مسؤولية لم تطلبها.',
    textEn:
        'Credentials are shared through a password manager link or a named user account created for the Freelancer, never by email, chat or a document. Multi-factor authentication remains with the Client\'s own device wherever the platform allows it. The Freelancer will not reuse a Client password anywhere else and will report any suspected compromise within one working day of noticing it.',
    textAr:
        'تُشارك بيانات الدخول عبر رابط مدير كلمات مرور أو حساب مستخدم مخصص للمستقل، لا بالبريد ولا بالمحادثة ولا في مستند. وتبقى المصادقة الثنائية على جهاز العميل حيث يسمح النظام. ولا يعيد المستقل استخدام كلمة مرور العميل في أي مكان آخر، ويبلّغ عن أي اشتباه في اختراق خلال يوم عمل من ملاحظته.',
  ),
  Clause(
    id: 'c-platform-change',
    groupId: 'risk',
    titleEn: 'When the platform changes underneath you',
    titleAr: 'حين تتغير المنصة تحت قدميك',
    plainEn:
        'A third-party tool can change its rules, its price or its interface and break the work. This says that is not your failure, and that the fix is new work.',
    plainAr:
        'قد تغيّر أداة خارجية قواعدها أو سعرها أو واجهتها فتُعطّل العمل. هذا البند يقول إن ذلك ليس إخفاقك، وإن الإصلاح عمل جديد.',
    useEn:
        'Any build on someone else\'s platform: an app store, a marketplace, a page builder, an ad network, an API. Say it before the first change, not after.',
    useAr:
        'أي بناء على منصة غيرك: متجر تطبيقات أو سوق أو منشئ صفحات أو شبكة إعلان أو واجهة برمجية. قل هذا قبل أول تغيير لا بعده.',
    textEn:
        'The Work depends on third-party platforms whose terms, pricing, interfaces and policies the Freelancer does not control. If a platform change, deprecation, suspension or price increase materially affects the Work, the parties will agree a revised scope, fee and delivery date in writing. Such a change is not a breach by either party, and work to adapt the deliverables is quoted as new work.',
    textAr:
        'يعتمد العمل على منصات خارجية لا يتحكم المستقل في شروطها وأسعارها وواجهاتها وسياساتها. وإذا أثّر تغيير في منصة أو إيقاف خدمة أو تعليق حساب أو رفع سعر تأثيراً جوهرياً في العمل، يتفق الطرفان كتابةً على نطاق وأجر وتاريخ تسليم معدّلة. ولا يُعدّ ذلك إخلالاً من أي طرف، والعمل على تكييف المخرجات يُسعّر كعمل جديد.',
  ),
  Clause(
    id: 'c-regulated-claims',
    groupId: 'relation',
    titleEn: 'Claims, prices and approvals the client owns',
    titleAr: 'الادعاءات والأسعار والموافقات التي يملكها العميل',
    plainEn:
        'You write or design what the client tells you to. Checking that a claim is lawful, a price is current or a regulated statement is approved is the client\'s job.',
    plainAr:
        'أنت تكتب أو تصمم ما يطلبه العميل. والتحقق من مشروعية ادعاء أو حداثة سعر أو اعتماد عبارة منظمة مسؤولية العميل.',
    useEn:
        'Marketing, health, finance, food, education and anything with a regulator. Ask for the approval in writing before publishing.',
    useAr:
        'التسويق والصحة والمال والغذاء والتعليم وكل ما له جهة تنظيم. اطلب الموافقة كتابةً قبل النشر.',
    textEn:
        'The Client is responsible for the accuracy and lawfulness of statements, prices, comparisons, testimonials and disclaimers in material it supplies or approves, and for obtaining any approval a regulator or platform requires. The Freelancer will include the wording the Client supplies and will flag anything that looks unsubstantiated, but does not verify legal compliance and is not liable for a claim the Client approved in writing.',
    textAr:
        'العميل مسؤول عن دقة وقانونية العبارات والأسعار والمقارنات والشهادات وإخلاءات المسؤولية في المواد التي يقدمها أو يعتمدها، وعن الحصول على أي موافقة تطلبها جهة تنظيم أو منصة. ويُدرج المستقل الصياغة التي يقدمها العميل وينبّه إلى أي عبارة تبدو غير مدعومة، لكنه لا يتحقق من الالتزام القانوني ولا يسأل عن ادعاء اعتمده العميل كتابةً.',
  ),
  Clause(
    id: 'c-insurance',
    groupId: 'risk',
    titleEn: 'Insurance each side carries',
    titleAr: 'التأمين الذي يحمله كل طرف',
    plainEn:
        'Says who insures what. It is a short clause that answers the question a serious client asks before signing, and it costs nothing to write.',
    plainAr:
        'يحدد من يؤمّن على ماذا. بند قصير يجيب عن سؤال يطرحه العميل الجدي قبل التوقيع، ولا يكلف شيئاً في الصياغة.',
    useEn:
        'Larger clients, on-site work, and any project touching money, health or personal data. Ask for their certificate too.',
    useAr:
        'العملاء الكبار، والعمل داخل مقر العميل، وأي مشروع يمسّ المال أو الصحة أو البيانات الشخصية. واطلب شهادتهم أيضاً.',
    textEn:
        'Each party maintains the insurance it considers appropriate for its own business. Where the Freelancer holds professional indemnity or public liability cover, the Freelancer will provide a certificate on request. The Client\'s insurance covers the Client\'s own premises, staff and business, and neither party is an insurer of the other.',
    textAr:
        'يحتفظ كل طرف بالتأمين الذي يراه مناسباً لنشاطه. وإذا كان لدى المستقل تأمين مسؤولية مهنية أو تأمين مسؤولية عامة، يقدّم شهادة عند الطلب. ويغطي تأمين العميل مقره وموظفيه ونشاطه، ولا يكون أي طرف مؤمّناً عن الآخر.',
  ),

];

/// What a client says, and the line that holds the clause.
const Map<String, List<String>> morePushbacks = {
  'c-advance-retainer': [
    'Client: "We pay at the end of the month, like everyone else." You: "The monthly fee holds your slot, so it is paid at the start. I can move the date by a few days if your finance team needs it."',
    'العميل: "ندفع في آخر الشهر كالجميع." أنت: "الأجر الشهري يحجز مكانك، لذلك يُدفع في البداية. وأستطيع تحريك الموعد أياماً قليلة إن احتاج قسم المالية ذلك."',
  ],
  'c-rush-fee': [
    'Client: "A rush fee is excessive." You: "To deliver early I move other clients, and the fee covers that. If the normal date works, there is no fee."',
    'العميل: "رسوم الاستعجال مبالغ فيها." أنت: "لأسلّم مبكراً أؤجل عملاء آخرين، والرسوم تغطي ذلك. وإن ناسبك الموعد المعتاد فلا رسوم."',
  ],
  'c-disputed-invoice': [
    'Client: "We pay nothing until every line is resolved." You: "Pay what is agreed on time and we settle the rest in two weeks. That is fair to both of us."',
    'العميل: "لا ندفع شيئاً حتى تُحسم كل البنود." أنت: "ادفع ما هو متفق عليه في وقته ونحسم الباقي خلال أسبوعين. هذا عادل لنا نحن الاثنين."',
  ],
  'c-source-files': [
    'Client: "We paid, so we want the editable files." You: "You own the final work. The editable files are a separate item with a separate price, and I am happy to quote it now."',
    'العميل: "لقد دفعنا ونريد الملفات القابلة للتعديل." أنت: "أنت تملك العمل النهائي. أما الملفات القابلة للتعديل فبند منفصل بسعر منفصل، ويسعدني تسعيره الآن."',
  ],
  'c-ai-tools': [
    'Client: "We do not want AI used at all." You: "Understood. I will mark that on the scope and not use it on any part of your work."',
    'العميل: "لا نريد استخدام الذكاء الاصطناعي إطلاقاً." أنت: "مفهوم. سأدوّن ذلك في النطاق ولن أستخدمه في أي جزء من عملك."',
  ],
  'c-credit': [
    'Client: "We do not credit contractors." You: "Then the contract says so in writing, and I will price the work knowing it cannot go in my portfolio."',
    'العميل: "لا نذكر أسماء المتعاقدين." أنت: "إذن يُكتب ذلك في العقد، وأسعّر العمل علماً أنه لن يدخل معرض أعمالي."',
  ],
  'c-scope-exclusions': [
    'Client: "Surely that is included." You: "It is not in the scope yet. Let me add a line and a price so that we are looking at the same thing."',
    'العميل: "بالتأكيد هذا مشمول." أنت: "ليس في النطاق بعد. دعني أضيف سطراً وسعراً لنكون ننظر إلى الشيء نفسه."',
  ],
  'c-feedback-window': [
    'Client: "The whole team will reply." You: "Great. One person collects it into one list, so I do not get five versions that disagree."',
    'العميل: "سيرد الفريق كله." أنت: "ممتاز. يجمع شخص واحد الملاحظات في قائمة واحدة، حتى لا تصلني خمس نسخ متعارضة."',
  ],
  'c-availability': [
    'Client: "We need you on call." You: "That is a different service with its own rate. Within working hours I reply in a day."',
    'العميل: "نحتاجك متاحاً دائماً." أنت: "هذه خدمة مختلفة بسعر مختلف. وفي ساعات العمل أرد خلال يوم."',
  ],
  'c-non-solicit': [
    'Client: "That limits us." You: "It only applies to people I bring in, for one year, and it can be settled with one fee."',
    'العميل: "هذا يقيدنا." أنت: "لا يسري إلا على من أحضرتهم أنا، ولمدة سنة، ويمكن تسويته برسم واحد."',
  ],
  'c-personal-data': [
    'Client: "You do not need to say that." You: "It protects you too. It shows how the data is handled if anyone ever asks."',
    'العميل: "لا حاجة لقول هذا." أنت: "إنه يحميك أنت أيضاً. يبين كيف تُعالج البيانات إن سأل أحد يوماً."',
  ],
  'c-return-materials': [
    'Client: "Keep it, we do not mind." You: "I would rather delete it. It is your information, and I should not hold it after we finish."',
    'العميل: "احتفظ بها، لا مانع لدينا." أنت: "أفضّل حذفها. فهي معلوماتكم، ولا ينبغي أن أبقيها بعد أن ننتهي."',
  ],
  'c-survival': [
    'Client: "Why does anything continue after we finish?" You: "Only payment, ownership and confidentiality. They would be meaningless if they stopped on the last day."',
    'العميل: "لماذا يستمر شيء بعد أن ننتهي؟" أنت: "الدفع والملكية والسرية فقط. وستفقد معناها لو توقفت في آخر يوم."',
  ],
  'c-refund': [
    'Client: "We want a full refund if we are not happy." You: "If I miss what we agreed, I will fix it or refund it. Taste after delivery is handled with revisions."',
    'العميل: "نريد استرداداً كاملاً إن لم نكن راضين." أنت: "إن أخللت بما اتفقنا عليه أصلحته أو رددت المبلغ. أما الذوق بعد التسليم فتعالجه المراجعات."',
  ],
  'c-client-materials': [
    'Client: "You should check it." You: "I will flag anything that looks wrong, but only you can know what you have rights to."',
    'العميل: "ينبغي أن تتحقق أنت." أنت: "سأنبّه إلى ما يبدو خاطئاً، لكن أنت وحدك تعرف ما تملك حقوقه."',
  ],
  'c-no-advice': [
    'Client: "We are relying on you." You: "I am happy to help you prepare, and for the final decision I recommend a qualified professional."',
    'العميل: "نحن نعتمد عليك." أنت: "يسعدني أن أساعدك في التحضير، وللقرار النهائي أنصح بمختص مؤهل."',
  ],
  'c-no-guarantee': [
    'Client: "We need guaranteed results." You: "I can guarantee my process and my reporting. The outcome depends on things neither of us controls."',
    'العميل: "نحتاج نتائج مضمونة." أنت: "أستطيع ضمان طريقتي وتقاريري. أما النتيجة فتعتمد على أمور لا يتحكم فيها أحد منا."',
  ],
  'c-e-signature': [
    'Client: "We need a wet signature." You: "Of course, send me the address and I will post a signed copy. Meanwhile we can start with the electronic version."',
    'العميل: "نحتاج توقيعاً بخط اليد." أنت: "بالتأكيد، أرسل لي العنوان وأرسل نسخة موقعة. وفي الأثناء نبدأ بالنسخة الإلكترونية."',
  ],
  'c-language': [
    'Client: "Our version should win." You: "I am fine with that, as long as we both agree on one version before signing."',
    'العميل: "نسختنا هي التي يجب أن تُعتمد." أنت: "لا مانع لدي، بشرط أن نتفق نحن الاثنين على نسخة واحدة قبل التوقيع."',
  ],
  'c-severability': [
    'Client: "Is this necessary?" You: "It is standard. It means one disputed sentence does not cancel the whole contract."',
    'العميل: "هل هذا ضروري؟" أنت: "إنه معتاد. يعني أن جملة واحدة متنازعاً عليها لا تلغي العقد كله."',
  ],
  'c-assignment': [
    'Client: "We may sell the company." You: "Then tell me, and I will agree in writing. I just want to know who I am working for."',
    'العميل: "قد نبيع الشركة." أنت: "أخبرني حينها وسأوافق كتابةً. أريد فقط أن أعرف لمن أعمل."',
  ],
};
