import '../models.dart';
import 'clauses_more.dart';

/// The clause library. Each entry says what the clause does in plain words,
/// when to insist on it, and the wording to paste.
const List<Clause> clauses = [
  ...baseClauses,
  ...moreClauses,
];

const List<Clause> baseClauses = [
  Clause(
    id: 'c-deposit',
    groupId: 'payment',
    titleEn: 'Deposit before work',
    titleAr: 'دفعة مقدمة قبل البدء',
    plainEn:
        'Part of the fee is paid before you start. It turns a promise into a commitment and covers your first days of work.',
    plainAr:
        'يُدفع جزء من الأجر قبل البدء. يحوّل الوعد إلى التزام ويغطي أيامك الأولى من العمل.',
    useEn:
        'Every project with a new client. 30% to 50% is normal; more when you buy materials or turn down other work.',
    useAr:
        'في كل مشروع مع عميل جديد. من 30 بالمئة إلى 50 بالمئة معتاد، وأكثر إذا اشتريت مواد أو رفضت عملاً آخر.',
    textEn:
        'The Client will pay a non-refundable deposit of {{deposit}} before work starts. The deposit is credited against the total fee. No work begins until the deposit clears.',
    textAr:
        'يدفع العميل دفعة مقدمة غير قابلة للرد مقدارها {{deposit}} قبل بدء العمل، وتُخصم من إجمالي الأجر. ولا يبدأ أي عمل قبل تحصيل الدفعة.',
  ),
  Clause(
    id: 'c-milestones',
    groupId: 'payment',
    titleEn: 'Milestone billing',
    titleAr: 'فوترة على مراحل',
    plainEn:
        'The fee is split across stages. Each stage is paid when delivered, and the next stage does not start until it is paid.',
    plainAr:
        'يُقسَّم الأجر على مراحل. تُدفع كل مرحلة عند تسليمها، ولا تبدأ المرحلة التالية قبل دفعها.',
    useEn:
        'Projects longer than three weeks, or any project where the client controls content and approvals.',
    useAr:
        'المشاريع التي تزيد على ثلاثة أسابيع، أو أي مشروع يتحكم فيه العميل بالمحتوى والموافقات.',
    textEn:
        'The fee is payable in stages as set out in the schedule. Each stage is invoiced on delivery. The next stage begins when the previous invoice is paid in full.',
    textAr:
        'يُدفع الأجر على مراحل وفق الجدول المرفق. وتُفوتر كل مرحلة عند تسليمها، وتبدأ المرحلة التالية عند دفع الفاتورة السابقة كاملة.',
  ),
  Clause(
    id: 'c-late-interest',
    groupId: 'payment',
    titleEn: 'Late payment interest',
    titleAr: 'فائدة التأخير',
    plainEn:
        'A stated percentage is added to an invoice that is paid late. It gives the client a reason to pay on time and gives you a number to point at.',
    plainAr:
        'تُضاف نسبة محددة إلى الفاتورة المتأخرة. تعطي العميل سبباً للدفع في الوقت وتُعطيك رقماً تستند إليه.',
    useEn:
        'Any agreement with a business client. Check the maximum rate the law allows where you work.',
    useAr:
        'أي اتفاق مع عميل تجاري. تحقق من الحد الأقصى الذي يسمح به القانون في بلدك.',
    textEn:
        'Invoices unpaid after the due date carry interest at {{lateFee}} from the due date until payment, calculated daily. The Client also pays any reasonable costs of recovering the debt.',
    textAr:
        'تحمل الفواتير غير المدفوعة بعد تاريخ الاستحقاق فائدة بنسبة {{lateFee}} من تاريخ الاستحقاق حتى الدفع، وتُحسب يومياً. ويدفع العميل أيضاً أي تكاليف معقولة لتحصيل الدين.',
  ),
  Clause(
    id: 'c-expenses',
    groupId: 'payment',
    titleEn: 'Expenses and third-party costs',
    titleAr: 'المصروفات وتكاليف الأطراف الثالثة',
    plainEn:
        'Says who pays for stock images, fonts, printing, travel and software, so none of it comes out of your fee by surprise.',
    plainAr:
        'تحدد من يدفع الصور والخطوط والطباعة والسفر والبرامج، حتى لا تُخصم من أجرك على غرة.',
    useEn:
        'Any project with materials, licences or travel. Name the biggest expected cost.',
    useAr:
        'أي مشروع فيه مواد أو تراخيص أو سفر. اذكر أكبر تكلفة متوقعة.',
    textEn:
        'Third-party costs (licences, stock assets, printing, travel, platform fees) are not included in the fee. They are either paid directly by the Client or approved in writing and re-invoiced at cost with receipts.',
    textAr:
        'لا تُشمل تكاليف الأطراف الثالثة (التراخيص والمواد الجاهزة والطباعة والسفر ورسوم المنصات) في الأجر. ويدفعها العميل مباشرة أو تُعتمد كتابةً وتُفوتر بسعر التكلفة مع الإيصالات.',
  ),
  Clause(
    id: 'c-suspension',
    groupId: 'payment',
    titleEn: 'Pause for non-payment',
    titleAr: 'إيقاف العمل عند عدم الدفع',
    plainEn:
        'You may stop working when an invoice goes unpaid, and the deadline moves with the delay. Without this you must keep working for free.',
    plainAr:
        'يجوز لك إيقاف العمل عند عدم دفع فاتورة، ويتحرك الموعد النهائي مع التأخير. بدون هذا البند عليك الاستمرار بلا مقابل.',
    useEn: 'Every agreement that includes a delivery date.',
    useAr: 'كل اتفاق يتضمن تاريخ تسليم.',
    textEn:
        'If an invoice remains unpaid 14 days after the due date, the Freelancer may suspend work after written notice. The delivery date is extended by the length of the suspension. Suspension is not a breach of this agreement.',
    textAr:
        'إذا بقيت فاتورة غير مدفوعة 14 يوماً بعد تاريخ الاستحقاق، يجوز للمستقل إيقاف العمل بعد إشعار كتابي. ويُمدَّد تاريخ التسليم بمدة الإيقاف. ولا يُعد الإيقاف إخلالاً بهذه الاتفاقية.',
  ),
  Clause(
    id: 'c-scope-definition',
    groupId: 'scope',
    titleEn: 'Defined deliverables',
    titleAr: 'مخرجات محددة',
    plainEn:
        'Lists exactly what you will hand over, in what format and how many. The list is what makes every later argument about scope decidable.',
    plainAr:
        'تسرد بدقة ما ستسلّمه وبأي صيغة وكم عدداً. القائمة هي ما يجعل أي خلاف لاحق حول النطاق قابلاً للحسم.',
    useEn: 'Every contract. Be specific enough that a stranger could check it.',
    useAr: 'كل عقد. كن محدداً بما يكفي ليتحقق منه شخص غريب.',
    textEn:
        'The Work consists of the deliverables listed in this agreement, in the formats and quantities stated. Anything not listed is outside the Work and is handled under the change procedure.',
    textAr:
        'يتكون العمل من المخرجات المذكورة في هذه الاتفاقية بالصيغ والأعداد المحددة. وأي شيء غير مذكور يخرج عن العمل ويُعالج وفق إجراء التغيير.',
  ),
  Clause(
    id: 'c-revisions',
    groupId: 'scope',
    titleEn: 'Revision rounds',
    titleAr: 'جولات المراجعة',
    plainEn:
        'A revision round is one set of comments sent together. This is what stops an endless trickle of small changes from becoming a second project.',
    plainAr:
        'جولة المراجعة هي مجموعة ملاحظات تُرسل معاً. هذا ما يمنع تدفق التعديلات الصغيرة بلا نهاية من أن يصبح مشروعاً ثانياً.',
    useEn:
        'All creative and written work. Say how many rounds are included and what a new round costs.',
    useAr:
        'كل عمل إبداعي أو مكتوب. اذكر عدد الجولات المشمولة وتكلفة الجولة الجديدة.',
    textEn:
        'The fee includes {{revisions}}. Each round is one set of consolidated comments delivered in a single message within five working days of the previous delivery. Additional rounds are billed at the hourly rate.',
    textAr:
        'يشمل الأجر {{revisions}}. وكل جولة هي مجموعة ملاحظات مجمّعة تُسلَّم في رسالة واحدة خلال خمسة أيام عمل من التسليم السابق. وتُفوتر الجولات الإضافية بسعر الساعة.',
  ),
  Clause(
    id: 'c-change-control',
    groupId: 'scope',
    titleEn: 'Change control',
    titleAr: 'ضبط التغييرات',
    plainEn:
        'New requests are quoted in writing before they start. Nothing is added silently, by either side.',
    plainAr:
        'تُسعَّر الطلبات الجديدة كتابةً قبل بدئها. ولا يُضاف شيء بصمت من أي طرف.',
    useEn:
        'Every project where the client says "one small thing" more than once.',
    useAr:
        'كل مشروع يقول فيه العميل "شيء صغير فقط" أكثر من مرة.',
    textEn:
        'Either party may request a change in writing. The Freelancer will state its effect on price and delivery date before any work on it begins. A change is binding only when both parties confirm it in writing, including by email.',
    textAr:
        'يجوز لأي طرف طلب تغيير كتابةً. ويبيّن المستقل أثره على السعر وتاريخ التسليم قبل بدء أي عمل عليه. ولا يُلزم التغيير إلا بتأكيد الطرفين كتابةً، بما في ذلك بالبريد الإلكتروني.',
  ),
  Clause(
    id: 'c-client-duties',
    groupId: 'scope',
    titleEn: 'Client responsibilities and delays',
    titleAr: 'التزامات العميل والتأخير',
    plainEn:
        'The client supplies content, access and approvals on time, and their delays move the deadline. Without it, their silence becomes your lateness.',
    plainAr:
        'يوفّر العميل المحتوى والوصول والموافقات في الوقت، وتأخيره يحرك الموعد النهائي. بدونها يصبح صمته تأخيراً منك.',
    useEn: 'Every contract that has a deadline.',
    useAr: 'كل عقد فيه موعد نهائي.',
    textEn:
        'The Client will provide the materials, access and approvals reasonably required, and will respond to requests for feedback within five working days. The delivery date is extended by any delay caused by the Client.',
    textAr:
        'يوفّر العميل المواد والوصول والموافقات المطلوبة بشكل معقول، ويرد على طلبات الملاحظات خلال خمسة أيام عمل. ويُمدَّد تاريخ التسليم بأي تأخير سببه العميل.',
  ),
  Clause(
    id: 'c-approval',
    groupId: 'scope',
    titleEn: 'Single approver',
    titleAr: 'معتمد واحد',
    plainEn:
        'One named person on the client side can approve. Otherwise three colleagues give three opinions and you rebuild the work for free.',
    plainAr:
        'شخص واحد محدد من جهة العميل يملك الموافقة. وإلا أعطى ثلاثة زملاء ثلاثة آراء وأعدت العمل بلا مقابل.',
    useEn: 'Any client with a team, an agency or more than one decision maker.',
    useAr: 'أي عميل لديه فريق أو وكالة أو أكثر من صاحب قرار.',
    textEn:
        'The Client names one person authorised to give approvals and consolidated feedback. Feedback from other people is collected by that person and delivered as one set of comments.',
    textAr:
        'يحدد العميل شخصاً واحداً مخولاً بمنح الموافقات وتجميع الملاحظات. ويجمع ذلك الشخص ملاحظات الآخرين ويسلّمها كمجموعة واحدة.',
  ),
  Clause(
    id: 'c-ip-transfer',
    groupId: 'ip',
    titleEn: 'Ownership on final payment',
    titleAr: 'الملكية عند الدفع النهائي',
    plainEn:
        'The client owns the finished work only when the last invoice is paid. Before that, the work stays yours.',
    plainAr:
        'يملك العميل العمل المنتهي فقط عند دفع الفاتورة الأخيرة. وقبل ذلك يبقى العمل ملكك.',
    useEn:
        'Every contract where you hand over something creative. Never transfer ownership on signature.',
    useAr:
        'كل عقد تسلّم فيه عملاً إبداعياً. لا تنقل الملكية عند التوقيع أبداً.',
    textEn:
        'All rights in the final deliverables transfer to the Client on receipt of full payment. Until then, the Freelancer retains all rights. If payment is not made, the Client has no licence to use the Work.',
    textAr:
        'تنتقل كل الحقوق في المخرجات النهائية إلى العميل عند استلام كامل المبلغ. وحتى ذلك الحين يحتفظ المستقل بكل الحقوق. وإذا لم يُدفع، فلا ترخيص للعميل باستخدام العمل.',
  ),
  Clause(
    id: 'c-ip-tools',
    groupId: 'ip',
    titleEn: 'Pre-existing materials and tools',
    titleAr: 'المواد والأدوات السابقة',
    plainEn:
        'You keep what you brought: frameworks, templates, brushes, code libraries. The client gets a licence to use them inside this project.',
    plainAr:
        'تحتفظ بما جئت به: الأطر والقوالب والفرش ومكتبات الشيفرة. ويحصل العميل على ترخيص لاستخدامها داخل هذا المشروع.',
    useEn:
        'Any work built on your own systems, or on licensed assets you reuse across clients.',
    useAr:
        'أي عمل مبني على أنظمتك أو على أصول مرخّصة تعيد استخدامها مع عملاء آخرين.',
    textEn:
        'The Freelancer retains ownership of pre-existing materials, tools, templates and know-how, and grants the Client a non-exclusive, perpetual licence to use them as part of the delivered Work only.',
    textAr:
        'يحتفظ المستقل بملكية المواد والأدوات والقوالب والخبرة السابقة، ويمنح العميل ترخيصاً غير حصري ودائماً لاستخدامها ضمن العمل المسلَّم فقط.',
  ),
  Clause(
    id: 'c-portfolio',
    groupId: 'ip',
    titleEn: 'Portfolio rights',
    titleAr: 'حق معرض الأعمال',
    plainEn:
        'You may show the work publicly. This is how the next client finds you, so ask for it explicitly.',
    plainAr:
        'يجوز لك عرض العمل علناً. بهذه الطريقة يجدك العميل التالي، فاطلبها صراحةً.',
    useEn:
        'Every project, with an opt-out for confidential or embargoed work.',
    useAr:
        'كل مشروع، مع إمكانية استثناء الأعمال السرية أو المؤجلة النشر.',
    textEn:
        'The Freelancer may display the finished Work in a portfolio, on a website and on social media, unless the Client objects in writing within 14 days of delivery.',
    textAr:
        'يجوز للمستقل عرض العمل المنتهي في معرض أعماله وعلى موقعه وعلى شبكاته الاجتماعية، ما لم يعترض العميل كتابةً خلال 14 يوماً من التسليم.',
  ),
  Clause(
    id: 'c-third-party-assets',
    groupId: 'ip',
    titleEn: 'Third-party assets and licences',
    titleAr: 'أصول وتراخيص الأطراف الثالثة',
    plainEn:
        'Fonts, images and music carry their own licences. Say who buys them and who is responsible if the licence does not cover the client\'s use.',
    plainAr:
        'الخطوط والصور والموسيقى لها تراخيصها. حدد من يشتريها ومن المسؤول إذا لم يغطِّ الترخيص استخدام العميل.',
    useEn: 'Any design or video work that uses stock assets.',
    useAr: 'أي عمل تصميم أو فيديو يستخدم أصولاً جاهزة.',
    textEn:
        'Third-party assets are used under their own licences. The Client is responsible for holding and renewing any licence needed for its intended use, and the Freelancer will list every asset used with its licence type.',
    textAr:
        'تُستخدم أصول الأطراف الثالثة وفق تراخيصها. والعميل مسؤول عن حيازة وتجديد أي ترخيص يحتاجه استخدامه المقصود، ويسرد المستقل كل أصل مستخدم ونوع ترخيصه.',
  ),
  Clause(
    id: 'c-confidentiality',
    groupId: 'confidential',
    titleEn: 'Mutual confidentiality',
    titleAr: 'سرية متبادلة',
    plainEn:
        'Both sides keep the other\'s non-public information private, during the work and after it.',
    plainAr:
        'يحفظ الطرفان سرية معلومات بعضهما غير العلنية أثناء العمل وبعده.',
    useEn:
        'Every contract. Add a period if the work touches data or trade secrets.',
    useAr: 'كل عقد. أضف مدة إذا لمس العمل بيانات أو أسراراً تجارية.',
    textEn:
        'Each party will keep the other\'s non-public information confidential, use it only for this project, and return or delete it on request. This obligation continues for two years after the agreement ends.',
    textAr:
        'يحفظ كل طرف سرية معلومات الآخر غير العلنية ويستخدمها في هذا المشروع فقط ويعيدها أو يحذفها عند الطلب. ويستمر هذا الالتزام سنتين بعد انتهاء الاتفاقية.',
  ),
  Clause(
    id: 'c-publicity',
    groupId: 'confidential',
    titleEn: 'No public mention',
    titleAr: 'عدم الإعلان',
    plainEn:
        'You may not announce the client, the project or the result without permission. The reverse protects you too: nobody announces your client list.',
    plainAr:
        'لا تعلن اسم العميل أو المشروع أو النتيجة دون إذن. والعكس يحميك أيضاً: لا أحد يعلن قائمة عملائك.',
    useEn:
        'Agency work, pre-launch products, and any client who is sensitive about competitors.',
    useAr:
        'أعمال الوكالات والمنتجات قبل الإطلاق وأي عميل حساس تجاه المنافسين.',
    textEn:
        'Neither party will publicly refer to the other, or to this project, in press, posts or case studies, without the other\'s written consent, except as required by law.',
    textAr:
        'لا يشير أي طرف علناً إلى الآخر أو إلى هذا المشروع في الصحافة أو المنشورات أو دراسات الحالة دون موافقة كتابية من الطرف الآخر، إلا ما يفرضه القانون.',
  ),
  Clause(
    id: 'c-termination-convenience',
    groupId: 'ending',
    titleEn: 'Termination for convenience',
    titleAr: 'الإنهاء دون سبب',
    plainEn:
        'Either side can end the work with notice. Without it, a client who goes quiet leaves you unable to take other work.',
    plainAr:
        'يجوز لأي طرف إنهاء العمل بإشعار. وبدونه يتركك عميل صامت عاجزاً عن قبول عمل آخر.',
    useEn: 'Retainers and long projects. 14 to 30 days is normal notice.',
    useAr: 'الريتينر والمشاريع الطويلة. الإشعار المعتاد من 14 إلى 30 يوماً.',
    textEn:
        'Either party may terminate this agreement by giving 14 days\' written notice. On termination, the Client pays for all work performed up to that date and for any non-cancellable third-party costs.',
    textAr:
        'يجوز لأي طرف إنهاء هذه الاتفاقية بإشعار كتابي مدته 14 يوماً. وعند الإنهاء، يدفع العميل مقابل كل عمل منجز حتى ذلك التاريخ وأي تكاليف طرف ثالث غير قابلة للإلغاء.',
  ),
  Clause(
    id: 'c-kill-fee',
    groupId: 'ending',
    titleEn: 'Cancellation fee',
    titleAr: 'تعويض الإلغاء',
    plainEn:
        'If the client walks away mid-project, you are paid for the time you set aside and cannot resell.',
    plainAr:
        'إذا انسحب العميل في منتصف المشروع، يُدفع لك مقابل الوقت الذي حجزته ولا يمكن إعادة بيعه.',
    useEn: 'Any project where you turn down other work to hold the dates.',
    useAr: 'أي مشروع ترفض فيه أعمالاً أخرى لحجز المواعيد.',
    textEn:
        'If the Client cancels after work has started, the Client pays for work completed plus a cancellation fee of 25% of the remaining fee. Deposits are non-refundable.',
    textAr:
        'إذا ألغى العميل بعد بدء العمل، يدفع مقابل ما أُنجز إضافة إلى تعويض إلغاء بنسبة 25 بالمئة من الأجر المتبقي. والدفعات المقدمة غير قابلة للرد.',
  ),
  Clause(
    id: 'c-termination-cause',
    groupId: 'ending',
    titleEn: 'Termination for breach',
    titleAr: 'الإنهاء بسبب الإخلال',
    plainEn:
        'A serious breach that is not fixed within a set time lets you end the contract and keep what you are owed.',
    plainAr:
        'الإخلال الجسيم الذي لا يُصلح خلال مدة محددة يتيح لك إنهاء العقد والاحتفاظ بحقوقك.',
    useEn: 'Every contract that runs longer than a single delivery.',
    useAr: 'كل عقد يستمر أكثر من تسليم واحد.',
    textEn:
        'Either party may terminate immediately if the other commits a material breach and does not remedy it within seven days of written notice, or becomes insolvent. Termination does not affect rights already accrued.',
    textAr:
        'يجوز لأي طرف الإنهاء فوراً إذا ارتكب الآخر إخلالاً جوهرياً ولم يصلحه خلال سبعة أيام من إشعار كتابي، أو أصبح معسراً. ولا يؤثر الإنهاء على الحقوق المستحقة سابقاً.',
  ),
  Clause(
    id: 'c-handover',
    groupId: 'ending',
    titleEn: 'Handover on ending',
    titleAr: 'التسليم عند الإنهاء',
    plainEn:
        'What you hand over when the work ends, and what you keep until the last invoice is paid.',
    plainAr:
        'ما تسلّمه عند انتهاء العمل، وما تحتفظ به حتى دفع الفاتورة الأخيرة.',
    useEn:
        'Projects with files, accounts or systems the client will keep using.',
    useAr:
        'المشاريع التي فيها ملفات أو حسابات أو أنظمة سيستمر العميل باستخدامها.',
    textEn:
        'On termination and payment of all amounts due, the Freelancer will deliver the work completed to that date and reasonable handover notes. The Freelancer may withhold final files until outstanding invoices are paid.',
    textAr:
        'عند الإنهاء ودفع كل المبالغ المستحقة، يسلّم المستقل العمل المنجز حتى ذلك التاريخ وملاحظات تسليم معقولة. ويجوز للمستقل حجز الملفات النهائية حتى دفع الفواتير المستحقة.',
  ),
  Clause(
    id: 'c-originality',
    groupId: 'risk',
    titleEn: 'Originality warranty',
    titleAr: 'ضمان الأصالة',
    plainEn:
        'You promise the work is yours to deliver and does not knowingly copy anyone. This is the promise clients care about most.',
    plainAr:
        'تعد بأن العمل ملكك ولا ينسخ عمل أحد عن علم. وهذا أكثر ما يهم العميل.',
    useEn:
        'Every creative contract, especially where the client will publish.',
    useAr: 'كل عقد إبداعي، خصوصاً حيث سينشر العميل.',
    textEn:
        'The Freelancer warrants that the Work is original, that it has the right to deliver it, and that it does not knowingly infringe any third-party right. The Freelancer will correct any infringement reported within 30 days at no charge.',
    textAr:
        'يضمن المستقل أن العمل أصلي وأنه يملك حق تسليمه وأنه لا ينتهك عن علم أي حق لطرف ثالث. ويصحح المستقل أي انتهاك يُبلَّغ عنه خلال 30 يوماً دون مقابل.',
  ),
  Clause(
    id: 'c-liability-cap',
    groupId: 'risk',
    titleEn: 'Liability cap',
    titleAr: 'سقف المسؤولية',
    plainEn:
        'Your total liability is capped at the fee you were paid. Without a cap, one mistake can cost more than the project earned.',
    plainAr:
        'مسؤوليتك الإجمالية محدودة بالأجر الذي استلمته. وبدون سقف، قد يكلفك خطأ واحد أكثر مما كسبه المشروع.',
    useEn:
        'Every contract. Keep the cap at the fee received; do not accept unlimited liability.',
    useAr:
        'كل عقد. اجعل السقف عند الأجر المستلم، ولا تقبل مسؤولية غير محدودة.',
    textEn:
        'The Freelancer\'s total liability arising from this agreement is limited to the total fee paid under it. Neither party is liable for indirect or consequential loss, including lost profit, lost data or lost opportunity.',
    textAr:
        'تقتصر المسؤولية الإجمالية للمستقل الناشئة عن هذه الاتفاقية على إجمالي الأجر المدفوع بموجبها. ولا يتحمل أي طرف الخسائر غير المباشرة أو التبعية، بما فيها الأرباح الفائتة أو فقدان البيانات أو الفرص.',
  ),
  Clause(
    id: 'c-force-majeure',
    groupId: 'risk',
    titleEn: 'Force majeure',
    titleAr: 'القوة القاهرة',
    plainEn:
        'Neither side is in breach when something outside their control stops the work, such as illness, a disaster or a platform outage.',
    plainAr:
        'لا يُعد أي طرف مخلاً عندما يوقف العملَ أمرٌ خارج سيطرته، كالمرض أو الكارثة أو انقطاع منصة.',
    useEn: 'Long projects and anything that depends on a third-party service.',
    useAr: 'المشاريع الطويلة وكل ما يعتمد على خدمة طرف ثالث.',
    textEn:
        'Neither party is liable for delay caused by events beyond its reasonable control. The affected party will notify the other promptly, and the affected obligations are suspended for the duration of the event.',
    textAr:
        'لا يتحمل أي طرف مسؤولية تأخير سببه أحداث خارجة عن سيطرته المعقولة. ويُخطر الطرف المتأثر الطرف الآخر فوراً، وتُعلَّق الالتزامات المتأثرة مدة استمرار الحدث.',
  ),
  Clause(
    id: 'c-independent',
    groupId: 'relation',
    titleEn: 'Independent contractor',
    titleAr: 'متعاقد مستقل',
    plainEn:
        'You are not an employee: you control how the work is done, and you handle your own tax and insurance.',
    plainAr:
        'أنت لست موظفاً: تتحكم بطريقة التنفيذ وتتولى ضرائبك وتأمينك.',
    useEn:
        'Every freelance contract. This clause is what keeps the relationship from being read as employment.',
    useAr:
        'كل عقد عمل حر. هذا البند هو ما يمنع تفسير العلاقة كتوظيف.',
    textEn:
        'The Freelancer is an independent contractor. Nothing in this agreement creates an employment, partnership or agency relationship. The Freelancer controls the method and hours of work and is responsible for their own taxes, insurance and equipment.',
    textAr:
        'المستقل متعاقد مستقل. ولا ينشئ أي بند في هذه الاتفاقية علاقة توظيف أو شراكة أو وكالة. ويتحكم المستقل بطريقة العمل وساعاته ومسؤول عن ضرائبه وتأمينه ومعداته.',
  ),
  Clause(
    id: 'c-exclusivity',
    groupId: 'relation',
    titleEn: 'No exclusivity',
    titleAr: 'عدم الحصرية',
    plainEn:
        'You may work with other clients, including competitors, unless the client pays for exclusivity.',
    plainAr:
        'يجوز لك العمل مع عملاء آخرين، بما فيهم المنافسون، ما لم يدفع العميل مقابل الحصرية.',
    useEn:
        'Any client who assumes your time is theirs alone. Exclusivity should cost extra.',
    useAr:
        'أي عميل يفترض أن وقتك له وحده. والحصرية يجب أن تُكلّف أكثر.',
    textEn:
        'The Freelancer may provide services to other clients, including competitors of the Client. Any exclusivity or non-compete restriction must be agreed separately in writing and paid for.',
    textAr:
        'يجوز للمستقل تقديم خدماته لعملاء آخرين، بما فيهم منافسو العميل. وأي حصرية أو منع منافسة يجب الاتفاق عليها كتابةً بشكل منفصل ومقابل.',
  ),
  Clause(
    id: 'c-governing-law',
    groupId: 'law',
    titleEn: 'Governing law',
    titleAr: 'القانون الحاكم',
    plainEn:
        'Says which country\'s law applies. Without it, a dispute can end up in the client\'s courts, thousands of kilometres away.',
    plainAr:
        'تحدد قانون أي دولة يُطبق. وبدونها قد ينتهي الخلاف في محاكم العميل على بعد آلاف الكيلومترات.',
    useEn: 'Every contract with a client in another country.',
    useAr: 'كل عقد مع عميل في بلد آخر.',
    textEn:
        'This agreement is governed by the laws of {{jurisdiction}}, and the courts of that jurisdiction have exclusive jurisdiction over any dispute arising from it.',
    textAr:
        'تخضع هذه الاتفاقية لقوانين {{jurisdiction}}، وتختص محاكم ذلك الاختصاص القضائي حصراً بأي نزاع ينشأ عنها.',
  ),
  Clause(
    id: 'c-dispute-steps',
    groupId: 'law',
    titleEn: 'Dispute steps before court',
    titleAr: 'خطوات النزاع قبل المحكمة',
    plainEn:
        'A short required sequence: talk, then mediate, then court. It resolves most small disputes without a lawyer.',
    plainAr:
        'تسلسل قصير إلزامي: الحوار ثم الوساطة ثم المحكمة. يحل معظم الخلافات الصغيرة دون محامٍ.',
    useEn:
        'Contracts with larger clients or larger amounts, where court is unrealistic for you.',
    useAr:
        'العقود مع عملاء أكبر أو بمبالغ أكبر، حيث لا تكون المحكمة واقعية لك.',
    textEn:
        'The parties will first attempt to resolve any dispute by discussion between senior representatives within 14 days. If that fails, they will attempt mediation before starting proceedings, except where urgent injunctive relief is needed.',
    textAr:
        'يسعى الطرفان أولاً إلى حل أي نزاع بالحوار بين ممثلين مخولين خلال 14 يوماً. وإذا فشل ذلك، يلجآن إلى الوساطة قبل رفع الدعوى، إلا حيث يلزم أمر قضائي عاجل.',
  ),
  Clause(
    id: 'c-notices',
    groupId: 'law',
    titleEn: 'Notices and email',
    titleAr: 'الإشعارات والبريد الإلكتروني',
    plainEn:
        'Says which address counts for formal notices, so "I never got it" does not undo a warning you sent.',
    plainAr:
        'تحدد العنوان المعتمد للإشعارات الرسمية، حتى لا يلغي "لم أستلم" تحذيراً أرسلته.',
    useEn:
        'Any contract where you may need to give notice: late payment, termination, breach.',
    useAr: 'أي عقد قد تحتاج فيه إلى إشعار: تأخر دفع، إنهاء، إخلال.',
    textEn:
        'Notices must be in writing and sent to the email addresses used by the parties for this project. A notice sent by email is deemed received on the next working day.',
    textAr:
        'تكون الإشعارات كتابية وتُرسل إلى عناوين البريد الإلكتروني التي يستخدمها الطرفان لهذا المشروع. ويُعد الإشعار المرسل بالبريد الإلكتروني مستلَماً في يوم العمل التالي.',
  ),
  Clause(
    id: 'c-whole-agreement',
    groupId: 'law',
    titleEn: 'Whole agreement',
    titleAr: 'كامل الاتفاق',
    plainEn:
        'The written contract replaces everything said in calls and messages. This is what stops an old promise being used against you.',
    plainAr:
        'يحل العقد المكتوب محل كل ما قيل في المكالمات والرسائل. هذا ما يمنع استخدام وعد قديم ضدك.',
    useEn: 'Every contract, especially after a long sales conversation.',
    useAr: 'كل عقد، خصوصاً بعد محادثة بيع طويلة.',
    textEn:
        'This agreement is the entire agreement between the parties and supersedes all prior discussions, quotes and representations. No variation is effective unless made in writing and agreed by both parties.',
    textAr:
        'هذه الاتفاقية هي الاتفاق الكامل بين الطرفين وتحل محل كل المناقشات والعروض والإقرارات السابقة. ولا يسري أي تعديل إلا إذا كان كتابةً وباتفاق الطرفين.',
  ),
  Clause(
    id: 'c-change-order',
    groupId: 'scope',
    titleEn: 'Changes in writing',
    titleAr: 'التغييرات كتابةً',
    plainEn:
        'Extra work needs a written yes and a price before you do it. Without this line, "can you just add" is free.',
    plainAr:
        'العمل الإضافي يحتاج موافقة كتابية وسعراً قبل تنفيذه. وبدون هذا البند يصبح "أضف هذا فقط" مجانياً.',
    useEn: 'Every fixed-price project, and any project with a written brief.',
    useAr: 'كل مشروع بسعر ثابت، وأي مشروع له موجز مكتوب.',
    textEn:
        'Any change to the scope, deliverables or timeline must be agreed in writing before the work is carried out. The Contractor will state the effect of the change on the fee and the delivery date, and no change is binding until the Client confirms it in writing.',
    textAr:
        'يجب الاتفاق كتابةً على أي تغيير في النطاق أو المُسلَّمات أو الجدول قبل تنفيذ العمل. ويبيّن المتعاقد أثر التغيير على الأجر وتاريخ التسليم، ولا يُلزم أي تغيير إلا بعد تأكيد العميل كتابةً.',
  ),
  Clause(
    id: 'c-late-payment-interest',
    groupId: 'payment',
    titleEn: 'Interest on late payment',
    titleAr: 'فائدة التأخر في السداد',
    plainEn:
        'A dated, small, automatic charge changes the maths of paying you last. It is a deterrent, not a punishment.',
    plainAr:
        'رسم صغير تلقائي ومحدد بتاريخ يغيّر حساب تأخير الدفع لك. وهو رادع لا عقاب.',
    useEn: 'Any contract with staged payments or a net-30 invoice.',
    useAr: 'أي عقد بدفعات مرحلية أو فاتورة بأجل 30 يوماً.',
    textEn:
        'Invoices are payable within [14/30] days. Overdue amounts carry interest at [1.5]% per month from the due date until paid, and the Client covers reasonable costs of recovery. The Contractor may suspend work on [7] days notice while an invoice is overdue.',
    textAr:
        'تُسدد الفواتير خلال [14/30] يوماً. وتُحمّل المبالغ المتأخرة فائدة بنسبة [1.5] بالمئة شهرياً من تاريخ الاستحقاق حتى السداد، ويتحمل العميل التكاليف المعقولة للتحصيل. ويجوز للمتعاقد إيقاف العمل بإشعار مدته [7] أيام ما دامت الفاتورة متأخرة.',
  ),
  Clause(
    id: 'c-taxes',
    groupId: 'payment',
    titleEn: 'Taxes on the invoice',
    titleAr: 'الضرائب على الفاتورة',
    plainEn:
        'Says whether the fee includes sales tax or VAT, and who pays it if the rate changes.',
    plainAr:
        'يوضح هل يشمل الأجر ضريبة المبيعات أو القيمة المضافة، ومن يدفعها إن تغيرت النسبة.',
    useEn: 'Any contract where the client is in another country or another tax regime.',
    useAr: 'أي عقد يكون فيه العميل في بلد آخر أو نظام ضريبي آخر.',
    textEn:
        'All fees are exclusive of any sales tax, value added tax or similar charge, which the Client pays where applicable. If the applicable rate changes between the date of this agreement and the date of an invoice, the invoice reflects the rate in force at that date.',
    textAr:
        'جميع الأتعاب لا تشمل ضريبة المبيعات أو القيمة المضافة أو أي رسم مماثل، ويدفعها العميل حيث تُطبق. وإذا تغيرت النسبة المعمول بها بين تاريخ هذا الاتفاق وتاريخ الفاتورة، تعكس الفاتورة النسبة السارية في ذلك التاريخ.',
  ),
  Clause(
    id: 'c-warranty',
    groupId: 'ip',
    titleEn: 'Fixing what is broken',
    titleAr: 'إصلاح ما يظهر فيه خلل',
    plainEn:
        'A short, defined period to fix genuine faults, and nothing beyond it.',
    plainAr:
        'مدة قصيرة محددة لإصلاح العيوب الحقيقية، ولا شيء بعدها.',
    useEn: 'Every project with a deliverable the client will use, such as a site, an app or a document.',
    useAr: 'كل مشروع بمخرج سيستخدمه العميل، كموقع أو تطبيق أو مستند.',
    textEn:
        'For 30 days after delivery the Contractor will correct, at no charge, any defect that makes the deliverable fail to meet the agreed specification. This does not cover new requirements, changes requested by the Client, or faults caused by third-party systems or by modifications the Contractor did not make.',
    textAr:
        'لمدة 30 يوماً بعد التسليم يصلح المتعاقد بلا مقابل أي عيب يمنع المخرج من مطابقة المواصفات المتفق عليها. ولا يشمل ذلك متطلبات جديدة أو تغييرات طلبها العميل أو أعطالاً تسبب فيها أنظمة طرف ثالث أو تعديلات لم يقم بها المتعاقد.',
  ),
  Clause(
    id: 'c-subcontract',
    groupId: 'risk',
    titleEn: 'Bringing in help',
    titleAr: 'الاستعانة بمساعدة',
    plainEn:
        'Whether you may use another freelancer, and who answers for their work.',
    plainAr:
        'هل يجوز لك استخدام مستقل آخر، ومن المسؤول عن عمله.',
    useEn: 'Any project large enough that you may need another pair of hands.',
    useAr: 'أي مشروع كبير بما يكفي لاحتياجك إلى يد أخرى.',
    textEn:
        'The Contractor may engage subcontractors for part of the work and remains responsible for their work as if it were the Contractor\'s own. The Contractor will ensure that anyone with access to the Client\'s confidential information is bound by equivalent confidentiality obligations.',
    textAr:
        'يجوز للمتعاقد الاستعانة بمتعاقدين من الباطن لجزء من العمل، ويبقى مسؤولاً عن عملهم كما لو كان عمله. ويضمن المتعاقد أن كل من يصل إلى معلومات العميل السرية ملتزم بتعهدات سرية مماثلة.',
  ),
  Clause(
    id: 'c-client-data',
    groupId: 'confidential',
    titleEn: 'Client data, and giving it back',
    titleAr: 'بيانات العميل وإعادتها',
    plainEn:
        'Covers personal data you handle for the client, and what happens to it at the end.',
    plainAr:
        'يغطي البيانات الشخصية التي تعالجها للعميل، وما يحدث لها في النهاية.',
    useEn: 'Any project with customer lists, logins, or personal data in it.',
    useAr: 'أي مشروع فيه قوائم عملاء أو بيانات دخول أو بيانات شخصية.',
    textEn:
        'The Contractor will use Client data only to perform this agreement, will keep it secure, and will not transfer it to any third party without written permission. On completion or termination the Contractor will return or delete the data within 30 days, except copies required by law or kept in routine backups, which remain subject to this clause.',
    textAr:
        'يستخدم المتعاقد بيانات العميل لأداء هذا الاتفاق فقط، ويحفظها بأمان، ولا ينقلها إلى طرف ثالث بلا إذن كتابي. وعند الإنجاز أو الإنهاء يعيد المتعاقد البيانات أو يحذفها خلال 30 يوماً، عدا النسخ التي يفرضها القانون أو الموجودة في نسخ احتياطية دورية، وتبقى خاضعة لهذا البند.',
  ),
  Clause(
    id: 'c-currency',
    groupId: 'payment',
    titleEn: 'Currency and exchange',
    titleAr: 'العملة والصرف',
    plainEn:
        'Names the currency, and who carries the difference if the rate moves.',
    plainAr:
        'يحدد العملة، ومن يتحمل الفرق إن تحرك سعر الصرف.',
    useEn: 'Any contract where you invoice a client in another currency.',
    useAr: 'أي عقد تصدر فيه فاتورة بعملة أخرى.',
    textEn:
        'All amounts are stated and payable in [currency]. Bank charges and transfer fees are borne by the Client. Where a payment is made in another currency, the amount received must equal the invoiced amount at the exchange rate on the invoice date.',
    textAr:
        'تُحدد جميع المبالغ وتُدفع بـ[العملة]. ويتحمل العميل رسوم البنك والتحويل. وإذا تم الدفع بعملة أخرى، يجب أن يساوي المبلغ المستلم المبلغ المفوتر بسعر الصرف في تاريخ الفاتورة.',
  ),
];
