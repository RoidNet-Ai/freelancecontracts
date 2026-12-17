import '../models.dart';

/// The second batch of client letters: the situations that come up in the
/// middle of a project, where one short message decides whether the next
/// month is calm or expensive.
const List<Letter> moreLetters = [
  Letter(
    id: 'l-kickoff',
    groupId: 'scope2',
    titleEn: 'Kickoff: put the plan in writing',
    titleAr: 'البداية: ثبّت الخطة كتابةً',
    whenEn: 'The day a project starts, once the contract is signed. It replaces three arguments later.',
    whenAr: 'يوم بدء المشروع بعد توقيع العقد. تغنيك عن ثلاثة خلافات لاحقة.',
    subjectEn: 'Kickoff for {{project}}: dates, contacts, what I need from you',
    subjectAr: 'بداية {{project}}: المواعيد وجهات الاتصال وما أحتاجه منك',
    bodyEn: '''
Hi {{client}},

Thank you for signing. Here is the plan as I have it, so we both work from the same page.

Deliverables: {{scope}}.
Fee and schedule: {{fee}}, {{terms}}.
Draft on [date], final delivery on [date].
Approver on your side: [name].
What I need from you before [date]: brand files, access, and the content listed in the brief.

If anything above is wrong, tell me this week and I will correct it before we start.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

شكراً على التوقيع. هذه هي الخطة كما فهمتها، لنعمل من الصفحة نفسها.

المخرجات: {{scope}}.
الأجر والجدول: {{fee}}، {{terms}}.
المسودة في [التاريخ]، والتسليم النهائي في [التاريخ].
جهة الاعتماد من طرفكم: [الاسم].
ما أحتاجه قبل [التاريخ]: ملفات الهوية والوصول والمحتوى المذكور في الموجز.

وإن كان في ما سبق خطأ، أخبرني هذا الأسبوع لأصححه قبل أن نبدأ.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-brief-gaps',
    groupId: 'scope2',
    titleEn: 'The brief is missing what I need to start',
    titleAr: 'الموجز ينقصه ما أحتاجه للبدء',
    whenEn: 'A brief arrives as three lines and a mood board. Ask before you guess, not after you deliver.',
    whenAr: 'يصل الموجز في ثلاثة أسطر ولوحة إلهام. اسأل قبل أن تخمّن لا بعد أن تسلّم.',
    subjectEn: 'Four questions before I start {{project}}',
    subjectAr: 'أربعة أسئلة قبل أن أبدأ {{project}}',
    bodyEn: '''
Hi {{client}},

I have read the brief and I can start as soon as four things are clear.

1. Who is the audience, in one sentence?
2. What does success look like: a number, a date, or an impression?
3. Which examples do you like, and what exactly do you like in them?
4. Who signs off, and by when?

I would rather ask now than deliver something well made and wrong. Once I have the answers I will send the plan and the dates the same day.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

قرأت الموجز وأستطيع البدء بمجرد وضوح أربعة أمور.

1. من الجمهور، في جملة واحدة؟
2. كيف يبدو النجاح: رقم أم تاريخ أم انطباع؟
3. أي الأمثلة يعجبكم، وما الذي يعجبكم فيها تحديداً؟
4. من يعتمد العمل، وبأي تاريخ؟

أفضل أن أسأل الآن على أن أسلّم عملاً متقناً في الاتجاه الخطأ. وحين تصلني الإجابات أرسل الخطة والمواعيد في اليوم نفسه.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-deadline-slip',
    groupId: 'relation2',
    titleEn: 'Tell a client you need more time',
    titleAr: 'أخبر العميل أنك تحتاج وقتاً أطول',
    whenEn: 'The day you know, not the day the deadline passes. Early bad news is a plan; late bad news is an apology.',
    whenAr:
        'يوم تعرف لا يوم يمر الموعد. الخبر المبكر خطة، والخبر المتأخر اعتذار.',
    subjectEn: 'A new date for {{project}}',
    subjectAr: 'موعد جديد لـ{{project}}',
    bodyEn: '''
Hi {{client}},

I need to move the delivery of {{project}} from [old date] to [new date]. I would rather tell you now than on the day.

What happened: [one honest sentence, no excuses].

What does not change: the scope, the fee and the standard of the work. To protect the new date I am [one specific step, such as pausing the secondary pages].

If the new date does not work for you, tell me and we will look at trimming the scope rather than rushing it.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

أحتاج إلى تحريك تسليم {{project}} من [التاريخ القديم] إلى [التاريخ الجديد]. أفضل أن أخبرك الآن لا في اليوم نفسه.

ما حدث: [جملة صادقة واحدة بلا أعذار].

ما لا يتغير: النطاق والأجر ومستوى العمل. ولحماية الموعد الجديد سأقوم بـ[خطوة محددة، مثل إيقاف الصفحات الثانوية].

وإن لم يناسبك الموعد الجديد فأخبرني، وسننظر في تقليص النطاق بدل الاستعجال.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-after-signoff',
    groupId: 'scope2',
    titleEn: 'One more change after approval',
    titleAr: 'تعديل إضافي بعد الاعتماد',
    whenEn: 'Approved work comes back with "just one small thing". Answer with a price and a date, not a sigh.',
    whenAr: 'يعود العمل المعتمد بـ"تعديل صغير فقط". رد بسعر وتاريخ لا بتحسّر.',
    subjectEn: 'Happy to make that change: here is what it takes',
    subjectAr: 'يسعدني تنفيذ هذا التعديل: هذا ما يتطلبه',
    bodyEn: '''
Hi {{client}},

Changes like this look small from your side of the screen, and this one touches [the layout, the copy, three screens].

I can do it two ways:

1. As a small change order: [amount], delivered [date].
2. Inside the next revision round, if you would rather batch it with the other notes.

Tell me which suits you and I will start. The approved version stays as it is until then, so nothing is lost.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

تعديلات كهذا تبدو صغيرة من جهتكم، وهذا التعديل يمس [التخطيط أو النص أو ثلاث شاشات].

أستطيع تنفيذه بطريقتين:

1. كأمر تغيير صغير: [المبلغ]، والتسليم [التاريخ].
2. ضمن جولة المراجعة القادمة، إن فضلتم جمعه مع بقية الملاحظات.

أخبرني بما يناسبك وأبدأ. وتبقى النسخة المعتمدة كما هي حتى ذلك الحين، فلا يضيع شيء.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-ghosted',
    groupId: 'relation2',
    titleEn: 'The client went quiet mid-project',
    titleAr: 'صمت العميل في منتصف المشروع',
    whenEn: 'Ten working days of silence with work waiting on their answer. One message, then a written pause.',
    whenAr:
        'عشرة أيام عمل من الصمت والعمل ينتظر ردهم. رسالة واحدة ثم إيقاف كتابي.',
    subjectEn: '{{project}}: checking whether we are still on',
    subjectAr: '{{project}}: أتأكد هل ما زلنا مستمرين',
    bodyEn: '''
Hi {{client}},

We stopped at [stage] waiting on [the thing you need]. That was ten working days ago, so I would rather check than assume.

If the project is still on, one line from you is enough and I will restart within two days.

If the timing has changed, that is fine too: tell me and we will agree a new date. If I hear nothing by [date], I will pause the work in writing and free the slot, and we can pick it up when you are ready.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

توقفنا عند [المرحلة] في انتظار [ما تحتاجه]. ومضى على ذلك عشرة أيام عمل، فأفضل أن أسأل لا أن أفترض.

إن كان المشروع مستمراً فسطر واحد منك يكفي، وأستأنف خلال يومين.

وإن تغيّر التوقيت فلا مشكلة: أخبرني ونتفق على موعد جديد. وإن لم يصلني رد حتى [التاريخ] سأوقف العمل كتابةً وأحرر الموعد، ونستأنف حين تكون جاهزاً.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-licence-beyond',
    groupId: 'money',
    titleEn: 'The work is used beyond the licence',
    titleAr: 'العمل يُستخدم خارج حدود الترخيص',
    whenEn: 'Your design shows up in an ad, a product or another brand, and the licence did not cover it.',
    whenAr:
        'يظهر تصميمك في إعلان أو منتج أو علامة أخرى، والترخيص لم يغطِّ ذلك.',
    subjectEn: 'A licence question about [the work]',
    subjectAr: 'سؤال عن ترخيص [العمل]',
    bodyEn: '''
Hi {{client}},

I saw [the work] used in [where]. I am glad it is working for you.

The licence we agreed covered [the original use]. This use is wider, so it needs a licence that matches it: [amount] for [territory and period], or a smaller fee limited to [the campaign].

Nothing has to come down while we sort it out. Send me a line and I will put the extension in writing today.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

رأيت [العمل] مستخدماً في [المكان]. ويسرني أنه يحقق نتيجة عندكم.

الترخيص المتفق عليه غطى [الاستخدام الأصلي]. وهذا الاستخدام أوسع، فيحتاج ترخيصاً يوازيه: [المبلغ] لـ[النطاق والمدة]، أو مبلغ أقل مقصور على [الحملة].

ولا حاجة إلى إزالة شيء أثناء الترتيب. أرسل لي سطراً وأضع التمديد كتابةً اليوم.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-vendor-forms',
    groupId: 'money',
    titleEn: 'Vendor forms, purchase orders and long terms',
    titleAr: 'نماذج الموردين وأوامر الشراء والدفع المؤجل',
    whenEn: 'A larger client sends a supplier pack with payment terms longer than your contract. Answer once, in writing.',
    whenAr: 'يرسل عميل أكبر حزمة موردين بشروط دفع أطول من عقدك. رد مرة واحدة كتابةً.',
    subjectEn: 'Onboarding documents for {{project}}',
    subjectAr: 'مستندات التسجيل لمشروع {{project}}',
    bodyEn: '''
Hi {{client}},

Thank you for the supplier pack. I can complete the forms today.

One point needs agreeing before I sign: the pack sets payment at 60 days, and our agreement says {{terms}}. I can work with 30 days from the invoice, and I can time invoices to your payment run so nothing sits waiting.

Two smaller things: I need a purchase order number for each invoice, and the name of the person who signs on your side.

Send those and the paperwork comes back the same day.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

شكراً على حزمة الموردين. أستطيع إكمال النماذج اليوم.

يبقى بند واحد نتفق عليه قبل التوقيع: الحزمة تحدد الدفع بعد 60 يوماً، واتفاقنا ينص على {{terms}}. أستطيع العمل بـ30 يوماً من تاريخ الفاتورة، ويمكنني توقيت الفواتير وفق دورة الدفع لديكم حتى لا يتأخر شيء.

وأمران أصغر: أحتاج رقم أمر شراء لكل فاتورة، واسم المفوض بالتوقيع من جهتكم.

أرسل ذلك ويعود الملف في اليوم نفسه.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-budget-lower',
    groupId: 'relation2',
    titleEn: 'The budget is below your price',
    titleAr: 'الميزانية أقل من سعرك',
    whenEn: 'They want the work and cannot pay the number. Offer a smaller job, not a discount.',
    whenAr: 'يريدون العمل ولا يستطيعون دفع المبلغ. اعرض عملاً أصغر لا خصماً.',
    subjectEn: 'Two ways to fit {{project}} into the budget',
    subjectAr: 'طريقتان لتناسب {{project}} الميزانية',
    bodyEn: '''
Hi {{client}},

Thank you for telling me the number. I would rather change the work than cut the price, because a discounted version of the same scope is how projects go wrong.

Two options at [budget]:

1. [core deliverable] only, with one round of revisions.
2. The full scope in two stages, the second paid from your next budget cycle.

The rate stays the same in both. Tell me which is closer and I will send the dates.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

شكراً لإخباري بالرقم. أفضل أن أعدّل العمل على أن أخفض السعر، لأن نسخة مخفّضة من النطاق نفسه هي بداية المشاكل.

خياران بمبلغ [الميزانية]:

1. [المخرج الأساسي] فقط، مع جولة مراجعة واحدة.
2. النطاق الكامل على مرحلتين، تُدفع الثانية من دورة ميزانيتكم القادمة.

ويبقى السعر كما هو في الحالتين. أخبرني أي الخيارين أقرب وأرسل المواعيد.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-referral',
    groupId: 'relation2',
    titleEn: 'Ask a happy client for an introduction',
    titleAr: 'اطلب من عميل راضٍ تعريفاً',
    whenEn: 'A week after you deliver something that worked. One specific ask, not "let me know if you know anyone".',
    whenAr: 'بعد أسبوع من تسليم عمل نجح. طلب محدد لا "أخبرني إن عرفت أحداً".',
    subjectEn: 'One favour after {{project}}',
    subjectAr: 'طلب واحد بعد {{project}}',
    bodyEn: '''
Hi {{client}},

A week on, I hope {{project}} is doing its job.

One favour, and it takes a minute: is there one person in your circle about to face the problem we just solved? A name and an introduction is enough, and I will take it from there. I will not mention you as a reference unless you tell me I can.

If it is easier to say no, say no and I will not ask again.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

بعد أسبوع، أرجو أن {{project}} يؤدي دوره.

وطلب واحد لا يستغرق دقيقة: هل في معارفك شخص على وشك مواجهة المشكلة نفسها التي حللناها؟ يكفي اسم وتعريف، وأكمل أنا الباقي. ولن أذكرك كمرجع إلا إذا سمحت لي.

وإن كان الرفض أسهل عليك، فاردد به ولن أسأل مرة أخرى.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-nda-first',
    groupId: 'relation2',
    titleEn: 'Ask for a mutual NDA before you share files',
    titleAr: 'اطلب اتفاقية سرية متبادلة قبل مشاركة الملفات',
    whenEn: 'A promising conversation turns to data, code or a product that has not launched.',
    whenAr: 'يتحول حديث واعد إلى بيانات أو شيفرة أو منتج لم يُطلق بعد.',
    subjectEn: 'A short mutual NDA before I send the files',
    subjectAr: 'اتفاقية سرية متبادلة قصيرة قبل أن أرسل الملفات',
    bodyEn: '''
Hi {{client}},

I am glad to look at [the material]. Before I do, I would like a short mutual NDA: two pages, two signatures, both directions, so your information and mine are protected by the same words.

I have attached a plain version. If you prefer your own template, send it and I will read it today.

Once it is signed I will send [what you are sharing] and my questions in one message.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

يسعدني الاطلاع على [المادة]. وقبل ذلك أود اتفاقية سرية متبادلة قصيرة: صفحتان وتوقيعان في الاتجاهين، فتُحمى معلوماتكم ومعلوماتي بالكلمات نفسها.

أرفقت نسخة بسيطة. وإن فضلتم قالبكم فأرسلوه وسأقرأه اليوم.

وبعد التوقيع أرسل [ما تشاركه] وأسئلتي في رسالة واحدة.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-payment-received',
    groupId: 'money',
    titleEn: 'Confirm a payment and close the loop',
    titleAr: 'أكّد استلام الدفعة وأغلق الملف',
    whenEn:
        'The moment the money lands. Two lines now save three emails later.',
    whenAr: 'لحظة وصول المبلغ. سطران الآن يوفّران ثلاثة رسائل لاحقاً.',
    subjectEn: 'Payment received: {{project}}',
    subjectAr: 'وصل السداد: {{project}}',
    bodyEn: '''
Hi {{client}},

Payment of [amount] for invoice [number] has arrived. Thank you.

The file is closed and the final deliverables are in [the shared folder], with [the working files] handed over as we agreed.

Two things that would make the next project faster: [a purchase order number up front] and [one approval channel]. I will build both into the next plan.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

وصل مبلغ [المبلغ] عن الفاتورة [الرقم]. شكراً لك.

أُغلق الملف، والمخرجات النهائية في [المجلد المشترك]، مع تسليم [ملفات العمل] كما اتفقنا.

وأمران يجعلان المشروع القادم أسرع: [رقم أمر الشراء مسبقاً] و[قناة اعتماد واحدة]. سأضع كليهما في الخطة القادمة.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-access-removal',
    groupId: 'relation2',
    titleEn: 'Ask for your access to be removed',
    titleAr: 'اطلب إزالة وصولك',
    whenEn: 'The day a project ends and you still hold the client\'s logins. It protects both of you, and it takes one message.',
    whenAr: 'يوم ينتهي مشروع وما زلت تحمل بيانات دخول العميل. يحمي الطرفين، ويكفي فيه سطر واحد.',
    subjectEn: '{{project}}: closing my access',
    subjectAr: '{{project}}: إغلاق وصولي',
    bodyEn: '''
Hi {{client}},

The project is delivered, so I am closing my side properly.

Access: I have removed myself from [accounts] as of today. If anything still shows my name as an admin, tell me and I will take it out.
Files: everything is in [link]. I keep a copy until {{date}}, then it is archived.
Passwords: any password you shared with me should be changed, even though I deleted it. That is good practice, not a comment on anyone.
Open items: [anything still waiting on you], otherwise nothing.

If you need me again, a new engagement and fresh access is all it takes.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

سُلّم المشروع، فأغلق جهتي كما ينبغي.

الوصول: أزلت نفسي من [الحسابات] اليوم. وإن ظهر اسمي مديراً في أي مكان فأبلغني وسأزيله.
الملفات: كل شيء في [رابط]. أحتفظ بنسخة حتى {{date}} ثم تُؤرشف.
كلمات المرور: غيّر أي كلمة مرور شاركتها معي، ولو أنني حذفتها. هذا إجراء سليم لا تعليق على أحد.
البنود المفتوحة: [أي شيء ما زال عندك]، وإلا فلا شيء.

إن احتجتني مجدداً، يكفي تعاقد جديد ووصول جديد.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-accessibility-scope',
    groupId: 'scope2',
    titleEn: 'Put the accessibility target in writing',
    titleAr: 'ثبّت هدف الوصول كتابةً',
    whenEn: 'Before an accessibility audit or a build where accessibility is promised. One message now saves the argument about which pages and which standard.',
    whenAr: 'قبل تدقيق وصول أو بناء يُوعد فيه بالوصول. رسالة واحدة الآن تمنع الجدل حول الصفحات والمعيار.',
    subjectEn: '{{project}}: the standard, the pages, and how I test',
    subjectAr: '{{project}}: المعيار والصفحات وطريقة الاختبار',
    bodyEn: '''
Hi {{client}},

Before I start, so we are measuring the same thing:

Standard: WCAG 2.2 Level AA. Say now if you need a different one or a certificate, because that changes the work.
Pages in scope: [list the templates and pages]. Anything added later, third-party embeds and PDFs are outside this round.
How I test: automated checks on every page, then manual keyboard, focus-order, zoom and screen-reader passes on the templates above. The report says which pages were checked by hand.
What I do not promise: that the site passes any certification, or that it meets the accessibility law of a particular country. I test against the standard, on the pages agreed.
Delivery: the report by {{deadline}}, then we agree remediation as separate work.

Reply "agreed" and I will start.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

قبل أن أبدأ، حتى نقيس الشيء نفسه:

المعيار: WCAG 2.2 المستوى AA. أخبرني الآن إن كنت تحتاج معياراً آخر أو شهادة، فذلك يغيّر العمل.
الصفحات المشمولة: [اذكر القوالب والصفحات]. وما يُضاف لاحقاً والمكوّنات المدمجة وملفات PDF خارج هذه الجولة.
طريقة الاختبار: فحوص آلية لكل صفحة، ثم فحص يدوي بلوحة المفاتيح وترتيب التركيز والتكبير وقارئ الشاشة على القوالب أعلاه. ويوضّح التقرير أي الصفحات فُحصت يدوياً.
ما لا أضمنه: اجتياز الموقع أي شهادة، أو مطابقته قانون الوصول في بلد بعينه. أختبر وفق المعيار وعلى الصفحات المتفق عليها.
التسليم: التقرير في {{deadline}}، ثم نتفق على الإصلاح كعمل منفصل.

أجب بـ"موافق" وأبدأ.

تحياتي،
{{freelancer}}
''',
  ),

];
