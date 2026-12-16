import '../models.dart';

/// Client letters. Short, polite, and specific: the tone that gets paid and
/// keeps the client.
const List<Letter> letters = [
  Letter(
    id: 'l-contract-first',
    groupId: 'relation2',
    titleEn: 'Ask for a contract before you start',
    titleAr: 'اطلب عقداً قبل أن تبدأ',
    whenEn:
        'A client wants to start today and suggests paperwork later. Send this before you open the file.',
    whenAr:
        'عميل يريد البدء اليوم ويقترح الأوراق لاحقاً. أرسلها قبل أن تفتح الملف.',
    subjectEn: 'Before we start: a one-page agreement',
    subjectAr: 'قبل أن نبدأ: اتفاقية من صفحة واحدة',
    bodyEn: '''
Hi {{client}},

Looking forward to starting {{project}}.

Before I begin, I'll send a short agreement covering the scope, the fee, the delivery date and how revisions work. It takes about ten minutes to read and it protects both of us: you know exactly what you are getting and when, and I can block the time with confidence.

I can start the moment it is signed. If you would rather use your own template, send it over and I will review it today.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

أتطلع لبدء {{project}}.

قبل أن أبدأ، سأرسل اتفاقية قصيرة تغطي النطاق والأجر وتاريخ التسليم وآلية المراجعات. قراءتها تستغرق نحو عشر دقائق وهي تحمي الطرفين: تعرف بالضبط ما ستحصل عليه ومتى، وأستطيع حجز الوقت بثقة.

أبدأ فور توقيعها. وإن كنت تفضل قالبك الخاص، أرسله وسأراجعه اليوم.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-proposal-followup',
    groupId: 'relation2',
    titleEn: 'Follow up on a proposal',
    titleAr: 'متابعة عرض سعر',
    whenEn:
        'Four or five working days after sending a quote, with no reply. Send it once, then wait.',
    whenAr:
        'بعد أربعة أو خمسة أيام عمل من إرسال العرض دون رد. أرسلها مرة واحدة ثم انتظر.',
    subjectEn: 'Following up on the {{project}} proposal',
    subjectAr: 'متابعة عرض {{project}}',
    bodyEn: '''
Hi {{client}},

I wanted to check that the proposal for {{project}} reached you and whether anything in it needs explaining.

If the timing is not right, that is completely fine: tell me and I will close the file and check back in a few months. If you would like to go ahead, I can hold the start date for seven days from today.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

أردت التأكد من وصول عرض {{project}} إليك، وإن كان في شيء يحتاج توضيحاً.

إن لم يكن التوقيت مناسباً فلا مشكلة إطلاقاً: أخبرني وسأغلق الملف وأعود بعد بضعة أشهر. وإن رغبت بالمتابعة، يمكنني حجز تاريخ البدء سبعة أيام من اليوم.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-deposit-reminder',
    groupId: 'money',
    titleEn: 'Deposit reminder before work starts',
    titleAr: 'تذكير بالدفعة المقدمة',
    whenEn:
        'The contract is signed but the deposit has not arrived and the start date is close.',
    whenAr:
        'العقد موقّع لكن الدفعة المقدمة لم تصل وتاريخ البدء يقترب.',
    subjectEn: 'Deposit for {{project}} and the start date',
    subjectAr: 'دفعة {{project}} وتاريخ البدء',
    bodyEn: '''
Hi {{client}},

The agreement for {{project}} is signed and I have the work planned for {{date}}.

The deposit of {{fee}} is what puts the project in the calendar. As soon as it arrives I will confirm the schedule and start. If it is easier to pay in two parts, tell me and we can arrange it.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

اتفاقية {{project}} موقّعة والعمل مجدول عندي في {{date}}.

الدفعة المقدمة البالغة {{fee}} هي ما يضع المشروع في التقويم. وبمجرد وصولها سأؤكد الجدول وأبدأ. وإن كان الدفع على جزئين أسهل، أخبرني لنرتبه.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-scope-creep',
    groupId: 'scope2',
    titleEn: 'Push back on extra work, warmly',
    titleAr: 'رفض عمل إضافي بلطف',
    whenEn:
        'The client adds "one more thing" that is outside the agreed scope. Send it the same day, before you do the work.',
    whenAr:
        'العميل يضيف "شيئاً آخر" خارج النطاق المتفق عليه. أرسلها في اليوم نفسه قبل تنفيذ العمل.',
    subjectEn: '{{project}}: the extra item you asked for',
    subjectAr: '{{project}}: البند الإضافي الذي طلبته',
    bodyEn: '''
Hi {{client}},

Happy to do this. It sits outside what we agreed for {{project}}, so I want to be clear about how it fits before I start.

It is about [estimate] of extra work. I can either add it as a change at {{fee}}, which moves delivery to {{date}}, or leave it for a second phase after this one is delivered. Both work for me; which do you prefer?

Everything already agreed stays exactly as it is.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

يسعدني تنفيذ هذا. لكنه خارج ما اتفقنا عليه في {{project}}، فأريد توضيح كيف يُدرج قبل أن أبدأ.

هو نحو [تقدير] من العمل الإضافي. يمكنني إضافته كتغيير بقيمة {{fee}} مع تحريك التسليم إلى {{date}}، أو تأجيله لمرحلة ثانية بعد تسليم هذه. الأمران مناسباني؛ أيهما تفضل؟

وكل ما اتفقنا عليه سابقاً يبقى كما هو تماماً.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-invoice-1',
    groupId: 'money',
    titleEn: 'First nudge: invoice just past due',
    titleAr: 'تذكير أول: فاتورة تأخرت قليلاً',
    whenEn:
        'One to three days after the due date. Assume it is an oversight; most of the time it is.',
    whenAr:
        'من يوم إلى ثلاثة أيام بعد تاريخ الاستحقاق. افترض أنه سهو؛ وفي أغلب الحالات هو كذلك.',
    subjectEn: 'Invoice {{invoice}} for {{project}}',
    subjectAr: 'الفاتورة {{invoice}} لمشروع {{project}}',
    bodyEn: '''
Hi {{client}},

A quick note that invoice {{invoice}} for {{fee}} was due on {{date}}. It may already be in your payment run, in which case please ignore this.

If anything about the invoice needs adjusting, tell me and I will fix it today. Otherwise, could you confirm when it is scheduled?

Thanks,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

ملاحظة سريعة: الفاتورة {{invoice}} بمبلغ {{fee}} كان استحقاقها في {{date}}. ربما هي في دورة الدفع لديكم بالفعل، وفي هذه الحالة تجاهلوا رسالتي.

وإن كان في الفاتورة ما يحتاج تعديلاً، أخبروني وسأصححه اليوم. وإلا، هل تؤكدون موعد دفعها؟

شكراً،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-invoice-2',
    groupId: 'money',
    titleEn: 'Second notice: two weeks late',
    titleAr: 'إشعار ثانٍ: تأخير أسبوعين',
    whenEn:
        'About 14 days past due. This one names the consequence and repeats the numbers.',
    whenAr:
        'نحو 14 يوماً بعد الاستحقاق. هذه الرسالة تذكر النتيجة وتعيد الأرقام.',
    subjectEn: 'Overdue: invoice {{invoice}}, {{fee}}',
    subjectAr: 'متأخرة: الفاتورة {{invoice}} بمبلغ {{fee}}',
    bodyEn: '''
Hi {{client}},

Invoice {{invoice}} for {{fee}} is now 14 days past its due date of {{date}}. I have not received payment or a note about it, so I am writing to ask for a date.

Our agreement provides for a late fee, which I have not applied yet. I would rather not add it. Could you confirm payment by [date you choose]?

If something has changed on your side, tell me: I am willing to agree a short payment plan in writing.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

الفاتورة {{invoice}} بمبلغ {{fee}} متأخرة الآن 14 يوماً عن تاريخ استحقاقها {{date}}. لم أستلم الدفعة ولا ملاحظة بشأنها، فأكتب لطلب موعد.

اتفاقنا ينص على غرامة تأخير، ولم أطبقها بعد، وأفضّل ألا أضيفها. هل تؤكدون الدفع بحلول [تاريخ تختاره]؟

وإن تغيّر شيء لديكم فأخبروني: أنا مستعد للاتفاق كتابةً على خطة سداد قصيرة.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-invoice-3',
    groupId: 'money',
    titleEn: 'Final notice before you escalate',
    titleAr: 'إشعار أخير قبل التصعيد',
    whenEn:
        'Thirty days or more past due, with two polite reminders already ignored. Say what happens next, once.',
    whenAr:
        'ثلاثون يوماً أو أكثر بعد الاستحقاق، مع تجاهل تذكيرين مهذبين. اذكر ما سيحدث بعدها، مرة واحدة.',
    subjectEn: 'Final notice: invoice {{invoice}}',
    subjectAr: 'إشعار أخير: الفاتورة {{invoice}}',
    bodyEn: '''
Hi {{client}},

Invoice {{invoice}} for {{fee}} is now 30 days overdue. I have written twice and had no reply.

I have paused all work on {{project}} until it is settled, as our agreement allows. If payment or a written plan does not reach me by [date], I will apply the late fee, hand the debt to a collection service, and stop the project permanently.

I would much rather finish the work and keep the relationship. A single reply today is enough to avoid all of that.

{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

الفاتورة {{invoice}} بمبلغ {{fee}} متأخرة الآن 30 يوماً. كتبت مرتين ولم يصلني رد.

أوقفت كل عمل على {{project}} حتى تسويتها، كما يسمح اتفاقنا. وإذا لم يصلني الدفع أو خطة كتابية بحلول [تاريخ]، سأطبق غرامة التأخير وأحوّل الدين إلى خدمة تحصيل وأوقف المشروع نهائياً.

أفضّل بكثير أن أكمل العمل وأحافظ على العلاقة. رد واحد اليوم يكفي لتجنب كل ذلك.

{{freelancer}}
''',
  ),
  Letter(
    id: 'l-price-increase',
    groupId: 'money',
    titleEn: 'Raise your rate with an existing client',
    titleAr: 'رفع سعرك مع عميل حالي',
    whenEn:
        'At least 30 days before the change, ideally at a renewal or a new project start. Never mid-project.',
    whenAr:
        'قبل التغيير 30 يوماً على الأقل، ويفضل عند التجديد أو بدء مشروع جديد. لا تفعلها في منتصف مشروع.',
    subjectEn: '{{project}}: rate from {{date}}',
    subjectAr: '{{project}}: السعر من {{date}}',
    bodyEn: '''
Hi {{client}},

Thank you for the work this year; {{project}} has been one of my favourite collaborations.

From {{date}}, my rate for this work will be {{fee}}. That is my first change since we started, and it reflects the scope the work has grown into and the time I now spend on it.

Everything already agreed stays at the current rate, including [current item]. For anything starting after {{date}}, the new rate applies.

I am glad to walk you through what the rate covers if that helps.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

شكراً على العمل هذا العام؛ كان {{project}} من أحب تعاوناتي.

من {{date}}، سيصبح سعري لهذا العمل {{fee}}. وهو أول تغيير منذ بدايتنا، ويعكس اتساع نطاق العمل والوقت الذي أصبح يستهلكه.

كل ما تم الاتفاق عليه سابقاً يبقى بالسعر الحالي، بما في ذلك [البند الحالي]. وأي عمل يبدأ بعد {{date}} يُطبق عليه السعر الجديد.

يسعدني أن أشرح لك ما يغطيه السعر إن كان ذلك مفيداً.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-decline',
    groupId: 'relation2',
    titleEn: 'Decline a project politely',
    titleAr: 'رفض مشروع بأدب',
    whenEn:
        'You are full, the fit is wrong, or the budget is far below your rate. Decline fast and leave the door open.',
    whenAr:
        'عندما تكون مشغولاً أو التناسب غير مناسب أو الميزانية أقل بكثير من سعرك. ارفض بسرعة واترك الباب مفتوحاً.',
    subjectEn: 'Re: {{project}}',
    subjectAr: 'بخصوص {{project}}',
    bodyEn: '''
Hi {{client}},

Thank you for thinking of me for {{project}}. I am going to pass this time: my schedule does not leave room to do it properly before {{date}}, and I would rather say no than deliver something rushed.

If it helps, I can suggest two people whose work I trust for this kind of project. And if the timing changes, I would be glad to talk.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

شكراً لتفكيرك بي في {{project}}. سأعتذر هذه المرة: جدولي لا يترك متسعاً لتنفيذه كما يجب قبل {{date}}، وأفضّل الاعتذار على تسليم عمل متعجل.

إن كان مفيداً، أستطيع ترشيح شخصين أثق بعملهما في هذا النوع من المشاريع. وإذا تغيّر التوقيت، يسعدني الحديث.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-terms-negotiation',
    groupId: 'money',
    titleEn: 'Negotiate payment terms',
    titleAr: 'التفاوض على شروط الدفع',
    whenEn:
        'A client\'s contract says 60 or 90 days, or "payment on publication". Ask before you sign.',
    whenAr:
        'عقد العميل ينص على 60 أو 90 يوماً أو "الدفع عند النشر". اسأل قبل التوقيع.',
    subjectEn: 'Payment terms before we sign',
    subjectAr: 'شروط الدفع قبل التوقيع',
    bodyEn: '''
Hi {{client}},

Thanks for sending the agreement. I can sign it today with one change: payment terms.

As a solo freelancer I cannot carry 60-day terms; my own costs fall due monthly. Could we set payment at {{date}} from the invoice date instead? I am happy to invoice on delivery and to split larger projects into milestones so nothing is a surprise.

Everything else in the document works for me.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

شكراً لإرسال الاتفاقية. يمكنني توقيعها اليوم مع تعديل واحد: شروط الدفع.

بصفتي مستقلاً منفرداً لا أستطيع تحمل شروط 60 يوماً؛ فتكاليفي مستحقة شهرياً. هل نتفق على الدفع خلال {{date}} من تاريخ الفاتورة بدلاً من ذلك؟ يسعدني إصدار الفاتورة عند التسليم وتقسيم المشاريع الكبيرة إلى مراحل حتى لا يكون هناك مفاجآت.

وبقية بنود المستند مناسبة لي.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-approval-delay',
    groupId: 'scope2',
    titleEn: 'Client feedback is late and the deadline is slipping',
    titleAr: 'تأخر ملاحظات العميل والموعد يضيق',
    whenEn:
        'Feedback was due and the delivery date depends on it. Send it the day it is late, not the day you miss the deadline.',
    whenAr:
        'كانت الملاحظات مستحقة وتاريخ التسليم يعتمد عليها. أرسلها في يوم التأخير لا في يوم تفويت الموعد.',
    subjectEn: '{{project}}: the delivery date and your feedback',
    subjectAr: '{{project}}: تاريخ التسليم وملاحظاتكم',
    bodyEn: '''
Hi {{client}},

Checking in on the feedback for the current stage of {{project}}. It was due on {{date}} and I have not received it yet.

The delivery date of {{deadline}} depends on it: I need two working days after your comments to turn them around. If the comments arrive by [date], the date holds. If they arrive later, delivery moves by the same number of days, and I will confirm the new date as soon as they land.

If it is easier, I can call for fifteen minutes and take the notes live.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

أتابع بخصوص ملاحظات المرحلة الحالية من {{project}}. كان موعدها {{date}} ولم تصل بعد.

تاريخ التسليم {{deadline}} يعتمد عليها: أحتاج يومَي عمل بعد ملاحظاتكم لتنفيذها. فإذا وصلت الملاحظات بحلول [تاريخ] بقي الموعد كما هو، وإن وصلت لاحقاً تحرك التسليم بعدد الأيام نفسه، وسأؤكد التاريخ الجديد فور وصولها.

وإن كان أسهل، يمكننا مكالمة خمس عشرة دقيقة وآخذ الملاحظات مباشرة.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-end-cleanly',
    groupId: 'relation2',
    titleEn: 'End a project cleanly',
    titleAr: 'إنهاء مشروع بلياقة',
    whenEn:
        'The work is done, or the relationship has run its course. Close the file so nothing is left ambiguous.',
    whenAr:
        'عند انتهاء العمل أو انتهاء العلاقة. أغلق الملف حتى لا يبقى شيء غامضاً.',
    subjectEn: '{{project}}: wrap-up and handover',
    subjectAr: '{{project}}: الختام والتسليم',
    bodyEn: '''
Hi {{client}},

{{project}} is complete from my side. Here is where everything stands:

- Final files: [link]
- Open items: [list, or "none"]
- Final invoice: {{fee}}, sent today, due {{date}}
- Support: 14 days of bug fixes from today

I will keep the working files for 90 days and then archive them. If you would like me to continue with [next thing], I would be glad to; otherwise thank you for a good project.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

اكتمل {{project}} من جهتي. وهذا وضع كل شيء:

- الملفات النهائية: [رابط]
- البنود المفتوحة: [قائمة أو "لا شيء"]
- الفاتورة الأخيرة: {{fee}}، أُرسلت اليوم، تستحق {{date}}
- الدعم: 14 يوماً لإصلاح الأخطاء من اليوم

سأحفظ ملفات العمل 90 يوماً ثم أؤرشفها. وإن أردت أن أكمل مع [الشيء التالي] يسعدني ذلك؛ وإلا فشكراً على مشروع جيد.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-testimonial',
    groupId: 'relation2',
    titleEn: 'Ask for a testimonial',
    titleAr: 'طلب شهادة من عميل',
    whenEn:
        'A few days after a project lands well. Ask for something specific; vague requests get vague answers.',
    whenAr:
        'بعد أيام من نجاح مشروع. اطلب شيئاً محدداً؛ الطلبات العامة تحصل على إجابات عامة.',
    subjectEn: 'A small favour after {{project}}',
    subjectAr: 'طلب صغير بعد {{project}}',
    bodyEn: '''
Hi {{client}},

I am glad {{project}} landed the way it did.

Would you be willing to write two or three sentences I could use on my site? The most useful thing for the next client is specific: what the problem was before we started, and what changed after.

No pressure at all, and if you would rather I draft something for you to edit, I can send three lines to approve.

Thank you,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

يسعدني أن {{project}} وصل إلى النتيجة التي أردناها.

هل تقبل كتابة سطرين أو ثلاثة أستخدمها على موقعي؟ الأنفع للعميل القادم هو التحديد: ما كانت المشكلة قبل أن نبدأ، وما الذي تغيّر بعد ذلك.

لا إلزام إطلاقاً، وإن كنت تفضّل أن أصيغ أنا شيئاً لتراجعه، أرسل ثلاثة أسطر لموافقتك.

شكراً،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-handover',
    groupId: 'scope2',
    titleEn: 'Hand over files and access',
    titleAr: 'تسليم الملفات والوصول',
    whenEn:
        'At the end of any project with accounts, logins or source files. This is what stops "can you send it again" for a year.',
    whenAr:
        'في نهاية أي مشروع فيه حسابات أو بيانات دخول أو ملفات مصدرية. هذا ما يوقف "أرسلها مرة أخرى" لسنة كاملة.',
    subjectEn: '{{project}}: files, access and how to use them',
    subjectAr: '{{project}}: الملفات والوصول وطريقة استخدامها',
    bodyEn: '''
Hi {{client}},

Everything is handed over. A short list so it is all in one place:

Files: [link], organised as [structure].
Access: you are now the owner of [accounts]. My access has been removed, as agreed.
Licences: [fonts/images] are licensed to you; keep the receipts.
How to update: [two lines of instructions, or a link to the guide].

I will keep a copy for 90 days in case anything is missing. After that it is archived.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

تم التسليم بالكامل. وهذه قائمة قصيرة ليكون كل شيء في مكان واحد:

الملفات: [رابط]، منظمة كـ[البنية].
الوصول: أصبحت مالكاً لـ[الحسابات]، وأُزيل وصولي كما اتفقنا.
التراخيص: [الخطوط/الصور] مرخّصة لك، فاحفظ الإيصالات.
طريقة التحديث: [سطران من التعليمات أو رابط الدليل].

سأحفظ نسخة 90 يوماً في حال نقص شيء، ثم تُؤرشف.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-scope-change',
    groupId: 'money',
    titleEn: 'A scope change is a new quote',
    titleAr: 'تغيير النطاق: عرض جديد',
    whenEn:
        'The moment a client asks for something the brief did not include. Sending this before you do the work is what keeps the extra free of charge.',
    whenAr:
        'لحظة أن يطلب العميل شيئاً لم يتضمنه الموجز. إرسال هذا قبل تنفيذ العمل هو ما يمنع أن يصبح الإضافي مجانياً.',
    subjectEn: '{{project}}: the extra you asked for, and what it costs',
    subjectAr: '{{project}}: الإضافة التي طلبتها وتكلفتها',
    bodyEn: '''
Hi {{client}},

Happy to do this. It is outside the brief we agreed, so I am quoting it separately rather than folding it in:

What you asked for: [one line].
What it adds: [hours] hours, [amount].
Effect on the timeline: [dates move / no change].

If you are happy with that, reply "approved" and I will start it today and add it to the next invoice. If you would rather keep to the original budget, we can hold it until phase two.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

يسعدني تنفيذ هذا. وهو خارج الموجز الذي اتفقنا عليه، لذا أقدمه بعرض منفصل بدل دمجه:

ما طلبته: [سطر واحد].
ما يضيفه: [ساعات] ساعة، [المبلغ].
أثره على الجدول: [تتغير التواريخ / لا تغيير].

إن كان ذلك مناسباً، رد بكلمة "موافق" وأبدأه اليوم وأضيفه إلى الفاتورة التالية. وإن كنت تفضل البقاء في الميزانية الأصلية، نؤجله إلى المرحلة الثانية.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-pause-unpaid',
    groupId: 'payment',
    titleEn: 'Pause notice on an unpaid invoice',
    titleAr: 'إشعار إيقاف بسبب فاتورة غير مدفوعة',
    whenEn:
        'After the reminder and before you stop work. It makes the pause a term of the contract rather than a decision you made in anger.',
    whenAr:
        'بعد التذكير وقبل أن توقف العمل. يجعله هذا بنداً في العقد لا قراراً اتخذته في لحظة غضب.',
    subjectEn: '{{project}}: work paused until invoice {{invoice}} is paid',
    subjectAr: '{{project}}: إيقاف العمل حتى سداد الفاتورة {{invoice}}',
    bodyEn: '''
Hi {{client}},

Invoice {{invoice}} for [amount] was due on [date] and is now [days] days late. I have not heard back on my last two messages.

From [date] I am pausing work on {{project}} until it is paid. Nothing is lost: the files are safe and I will restart within two working days of payment clearing.

The [deliverable] due on [date] will move by the length of the pause. If the delay is a problem on your side, tell me today and we will find a date that works.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

الفاتورة {{invoice}} بمبلغ [المبلغ] كان موعد سدادها [التاريخ] وهي الآن متأخرة [أيام] يوماً. ولم يصلني رد على رسالتيّ الأخيرتين.

اعتباراً من [التاريخ] أوقف العمل على {{project}} حتى السداد. ولن يضيع شيء: الملفات محفوظة وأستأنف خلال يومَي عمل من وصول الدفعة.

و[المُسلَّم] المستحق في [التاريخ] سيتأخر بمدة الإيقاف. وإن كان التأخير مشكلة عندك، أخبرني اليوم ونجد تاريخاً مناسباً.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-final-notice',
    groupId: 'money',
    titleEn: 'Final notice before collection',
    titleAr: 'إشعار أخير قبل التحصيل',
    whenEn:
        'Day 45, after the pause and the interest note, and only when you are willing to follow through.',
    whenAr:
        'اليوم 45، بعد الإيقاف وملاحظة الفائدة، وفقط إن كنت مستعداً للتنفيذ.',
    subjectEn: 'Final notice: invoice {{invoice}}, {{amount}}',
    subjectAr: 'إشعار أخير: الفاتورة {{invoice}}، {{amount}}',
    bodyEn: '''
Hi {{client}},

This is a final notice before I refer invoice {{invoice}} for collection.

Amount: {{amount}} plus {{interest}} interest to date.
Original due date: {{due}}.
Payment by: {{date}}.

If payment arrives by {{date}} the matter closes and no further costs are added. After that date I will refer the debt and the reasonable costs of recovery will be added to it.

If there is a dispute about the work, tell me today and name it, and we will deal with that instead.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

هذا إشعار أخير قبل إحالة الفاتورة {{invoice}} للتحصيل.

المبلغ: {{amount}} إضافة إلى فائدة {{interest}} حتى الآن.
تاريخ الاستحقاق الأصلي: {{due}}.
السداد حتى: {{date}}.

إن وصل السداد حتى {{date}} يُغلق الأمر ولا تُضاف تكاليف أخرى. وبعد ذلك التاريخ أحيل الدين وتُضاف إليه التكاليف المعقولة للتحصيل.

وإن كان هناك خلاف على العمل، أخبرني اليوم وسمِّه، ونعالج ذلك بدلاً منه.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-revisions-done',
    groupId: 'money',
    titleEn: 'The revision rounds are used',
    titleAr: 'انتهت جولات المراجعة',
    whenEn:
        'When the client asks for a fourth round on a contract that included two.',
    whenAr:
        'حين يطلب العميل جولة رابعة في عقد يتضمن جولتين.',
    subjectEn: '{{project}}: the included rounds are complete',
    subjectAr: '{{project}}: اكتملت الجولات المشمولة',
    bodyEn: '''
Hi {{client}},

We included {{rounds}} rounds of revision in the brief, and they are now complete. The work as it stands is ready to sign off.

Happy to keep going: another round is [amount], and a round that changes the direction is a new quote rather than a revision.

Tell me which you would like and I will start it today.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

ضمّنا {{rounds}} جولات مراجعة في الموجز، وقد اكتملت. والعمل كما هو جاهز للاعتماد.

ويسعدني الاستمرار: الجولة الإضافية بـ[المبلغ]، والجولة التي تغيّر الاتجاه عرض جديد لا مراجعة.

أخبرني بما تريد وأبدأ اليوم.

تحياتي،
{{freelancer}}
''',
  ),
  Letter(
    id: 'l-deposit-first',
    groupId: 'money',
    titleEn: 'Booking a date needs a deposit',
    titleAr: 'حجز الموعد يحتاج دفعة مقدمة',
    whenEn:
        'When a client wants a date held but has not paid anything. Send it before you block the calendar.',
    whenAr:
        'حين يريد العميل حجز موعد ولم يدفع شيئاً. أرسلها قبل أن تحجب التقويم.',
    subjectEn: '{{project}}: holding the {{date}} start',
    subjectAr: '{{project}}: حجز بدء {{date}}',
    bodyEn: '''
Hi {{client}},

I can hold {{date}} for you. To put it in the calendar I need the deposit of {{amount}}, which is {{percent}} of the fee and comes off the final invoice.

Until it arrives the date stays open, and I will tell you if someone else asks for it rather than holding it quietly.

Here is the payment link: [link]. Once it clears I will send the calendar invite and the brief to sign.

Best,
{{freelancer}}
''',
    bodyAr: '''
مرحباً {{client}}،

أستطيع حجز {{date}} لك. ولإثباته في التقويم أحتاج الدفعة المقدمة {{amount}}، وهي {{percent}} من الأجر وتُخصم من الفاتورة الأخيرة.

وحتى وصولها يبقى الموعد مفتوحاً، وسأخبرك إن طلبه غيرك بدل أن أحجزه بصمت.

وهذا رابط الدفع: [رابط]. وبعد تحصيلها أرسل دعوة التقويم والموجز للتوقيع.

تحياتي،
{{freelancer}}
''',
  ),
];
