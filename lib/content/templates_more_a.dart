import '../models.dart';

/// More contracts, batch A: software, upkeep, language and assistant work.
const List<ContractTemplate> templatesA = [
  ContractTemplate(
    id: 'software-development',
    groupId: 'project',
    titleEn: 'Software or app development agreement',
    titleAr: 'عقد تطوير برمجيات أو تطبيق',
    summaryEn:
        'For building an app or a custom tool in stages, with acceptance tests, source code handover and a bug-fix window.',
    summaryAr:
        'لبناء تطبيق أو أداة مخصصة على مراحل، مع اختبار القبول وتسليم الشيفرة المصدرية وفترة لإصلاح الأخطاء.',
    bodyEn: '''
SOFTWARE DEVELOPMENT AGREEMENT

This agreement is made on {{start}} between {{freelancer}} ("the Developer") and {{client}} ("the Client").

1. The software
The Developer will build {{scope}} for the project "{{project}}" (the "Software"). The list of features in the written specification is the whole of the Software. A feature not on the list is a change under clause 5.

2. Fee and payment
The fee is {{fee}}. {{deposit}} The rest is invoiced at the end of each stage in the schedule. Invoices are payable {{terms}}. The next stage starts when the previous invoice is paid.

3. Delivery
The Developer will deliver a working version for testing by {{deadline}}. The Client will test it and report problems in writing within seven working days.

4. Acceptance
The Software is accepted when it does what the specification says. If the Client does not report a failure against the specification within seven working days, it is accepted. A failure is a feature that does not work as written. A wish for something different is not a failure.

5. Changes
A change to the specification is agreed in writing before work starts. The Developer states the extra cost and the effect on the delivery date. Neither side is bound by a change until both agree, including by email.

6. Client duties
The Client will provide content, test accounts, third-party access and decisions on time. Each day of delay on the Client's side moves the delivery date by one day.

7. Third-party services
The Software may rely on third-party services such as hosting, app stores, payment providers and software libraries. Their prices, rules and outages are outside the Developer's control. The Client pays their fees and holds the accounts in their own name.

8. Source code and ownership
On receipt of full payment the Client owns the source code written for this project. The Developer keeps ownership of general tools, libraries and know-how used to build it, and gives the Client a permanent licence to use them as part of the Software. Open-source parts stay under their own licences.

9. Bug-fix window
For 30 days after acceptance the Developer will fix defects in the delivered features at no charge. Fixes for new devices, new operating system versions and new features are paid work.

10. Security and data
The Developer will follow normal industry care to keep the Software secure. The Client is responsible for the data that people enter and for the legal notices the Software needs, such as a privacy policy.

11. Confidentiality
Each side keeps the other's non-public information private and uses it only for this project.

12. Ending early
Either side may end this agreement in writing. The Client then pays for all work done to that date, plus a cancellation fee of 25% of the unpaid fee. The Developer hands over the work completed so far once those amounts are paid.

13. Liability
Neither side is liable for indirect loss such as lost profit or lost data. The Developer's total liability is limited to the fee received.

14. Law
This agreement is governed by the law of {{jurisdiction}}. The sides will first try to settle a dispute by talking.

{{notes}}

SIGNED

Developer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عقد تطوير برمجيات

أُبرم هذا العقد بتاريخ {{start}} بين {{freelancer}} ("المطوّر") و{{client}} ("العميل").

1. البرنامج
يبني المطوّر {{scope}} ضمن مشروع "{{project}}" ("البرنامج"). قائمة الميزات في المواصفات المكتوبة هي كامل البرنامج. وأي ميزة غير مذكورة فيها تُعالج كتغيير وفق البند 5.

2. الأجر والدفع
الأجر هو {{fee}}. {{deposit}} ويُفوتر الباقي في نهاية كل مرحلة وفق الجدول. وتُدفع الفواتير {{terms}}. وتبدأ المرحلة التالية عند دفع الفاتورة السابقة.

3. التسليم
يسلّم المطوّر نسخة تعمل للاختبار بتاريخ {{deadline}}. ويختبرها العميل ويبلّغ عن المشكلات كتابةً خلال سبعة أيام عمل.

4. القبول
يُعتبر البرنامج مقبولاً حين يؤدي ما تقوله المواصفات. وإذا لم يبلّغ العميل عن عطل مخالف للمواصفات خلال سبعة أيام عمل فهو مقبول. والعطل هو ميزة لا تعمل كما كُتب. أما الرغبة في شيء مختلف فليست عطلاً.

5. التغييرات
يُتفق على أي تغيير في المواصفات كتابةً قبل بدء العمل. ويذكر المطوّر التكلفة الإضافية وأثرها على موعد التسليم. ولا يلتزم أي طرف بالتغيير حتى يتفقا كتابةً، بما في ذلك بالبريد الإلكتروني.

6. التزامات العميل
يوفّر العميل المحتوى وحسابات الاختبار والوصول إلى الخدمات الخارجية والقرارات في وقتها. وكل يوم تأخير من جهة العميل يؤخر موعد التسليم يوماً.

7. الخدمات الخارجية
قد يعتمد البرنامج على خدمات خارجية مثل الاستضافة والمتاجر ومزودي الدفع والمكتبات البرمجية. وأسعارها وقواعدها وأعطالها خارج سيطرة المطوّر. ويدفع العميل رسومها ويملك حساباتها باسمه.

8. الشيفرة المصدرية والملكية
عند استلام كامل المبلغ يملك العميل الشيفرة المصدرية المكتوبة لهذا المشروع. ويحتفظ المطوّر بملكية الأدوات العامة والمكتبات والخبرة المستخدمة في البناء، ويمنح العميل ترخيصاً دائماً باستخدامها كجزء من البرنامج. وتبقى الأجزاء مفتوحة المصدر تحت تراخيصها الخاصة.

9. فترة إصلاح الأخطاء
يصلح المطوّر الأعطال في الميزات المسلّمة دون مقابل لمدة 30 يوماً بعد القبول. أما الإصلاحات لأجهزة جديدة أو إصدارات نظام جديدة أو ميزات جديدة فهي عمل مدفوع.

10. الأمان والبيانات
يتبع المطوّر العناية المعتادة في المجال للحفاظ على أمان البرنامج. ويتحمل العميل مسؤولية البيانات التي يدخلها الناس والإشعارات القانونية التي يحتاجها البرنامج مثل سياسة الخصوصية.

11. السرية
يحفظ كل طرف معلومات الآخر غير العلنية ولا يستخدمها إلا لهذا المشروع.

12. الإنهاء المبكر
يجوز لأي طرف إنهاء العقد كتابةً. ويدفع العميل حينها مقابل كل عمل أُنجز حتى ذلك التاريخ، إضافة إلى تعويض إلغاء بنسبة 25 بالمئة من الأجر غير المدفوع. ويسلّم المطوّر ما أنجزه بعد دفع هذه المبالغ.

13. المسؤولية
لا يتحمل أي طرف المسؤولية عن الخسائر غير المباشرة مثل ضياع الربح أو البيانات. وتقتصر مسؤولية المطوّر الإجمالية على الأجر المستلم.

14. القانون
يخضع هذا العقد لقانون {{jurisdiction}}. ويحاول الطرفان أولاً تسوية أي خلاف بالحوار.

{{notes}}

التوقيعات

المطوّر: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'website-maintenance',
    groupId: 'ongoing',
    titleEn: 'Website care and support plan',
    titleAr: 'عقد صيانة ودعم موقع',
    summaryEn:
        'A monthly plan for updates, backups and small fixes, with response times and what is not included.',
    summaryAr:
        'خطة شهرية للتحديثات والنسخ الاحتياطي والإصلاحات الصغيرة، مع أوقات الاستجابة وما لا تشمله الخطة.',
    bodyEn: '''
WEBSITE CARE AND SUPPORT PLAN

This plan starts on {{start}} between {{freelancer}} ("the Freelancer") and {{client}} ("the Client") for the site described as "{{project}}".

1. What the plan covers
Each month the Freelancer will: {{scope}}. The list is the whole plan. Anything else is extra work quoted before it starts.

2. Monthly fee
The fee is {{fee}} per month, invoiced at the start of the month and payable {{terms}}. Unused time does not carry over to the next month.

3. Response times
Requests are sent by email. The Freelancer will answer within one working day. Urgent faults, meaning the site is down or cannot take orders, are looked at within four working hours during the Freelancer's normal working days.

4. Extra work
Work outside the plan is billed at the Freelancer's hourly rate after the Client approves an estimate in writing. A new page, a redesign, new features and training are extra work.

5. Access
The Client gives the Freelancer the logins needed and keeps the accounts, domain and hosting in the Client's own name. The Freelancer will keep logins private and delete them when the plan ends.

6. Backups and updates
The Freelancer will keep a backup before each update. If an update breaks the site the Freelancer will restore the backup and tell the Client. The Freelancer cannot promise that a third-party plugin will always work after its maker changes it.

7. What is not promised
The Freelancer does not promise the site will never go down, never be attacked or rank at a certain place in search results. Hosting and plugin faults caused by others are outside the plan, although the Freelancer will help the Client report them.

8. Minimum term and notice
The plan runs for an initial three months. After that it continues month by month. Either side may end it with 30 days' written notice.

9. Late payment
If an invoice is more than ten days late the Freelancer may pause the plan until it is paid. {{lateFee}}

10. Ownership
Work paid for under this plan belongs to the Client. The Freelancer keeps their own tools and methods.

11. Liability
The Freelancer is not liable for indirect loss such as lost sales while the site is down. Their total liability in any month is limited to the fee for that month.

12. Law
This plan is governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Freelancer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عقد صيانة ودعم موقع

تبدأ هذه الخطة بتاريخ {{start}} بين {{freelancer}} ("المستقل") و{{client}} ("العميل") للموقع الموصوف بأنه "{{project}}".

1. ما تشمله الخطة
يقوم المستقل كل شهر بما يلي: {{scope}}. وهذه القائمة هي كامل الخطة. وأي شيء آخر عمل إضافي يُسعَّر قبل بدئه.

2. الرسوم الشهرية
الرسوم هي {{fee}} شهرياً، وتُفوتر في بداية الشهر وتُدفع {{terms}}. والوقت غير المستخدم لا يُرحَّل إلى الشهر التالي.

3. أوقات الاستجابة
تُرسل الطلبات بالبريد الإلكتروني. ويرد المستقل خلال يوم عمل واحد. أما الأعطال العاجلة، أي توقف الموقع أو عجزه عن استقبال الطلبات، فينظر فيها خلال أربع ساعات عمل في أيام عمل المستقل المعتادة.

4. العمل الإضافي
يُحاسَب العمل خارج الخطة بأجر الساعة لدى المستقل بعد موافقة العميل كتابةً على تقدير. والصفحة الجديدة وإعادة التصميم والميزات الجديدة والتدريب كلها عمل إضافي.

5. الوصول
يعطي العميل المستقل بيانات الدخول اللازمة، ويبقي الحسابات والنطاق والاستضافة باسمه. ويحفظ المستقل بيانات الدخول سرية ويحذفها عند انتهاء الخطة.

6. النسخ الاحتياطي والتحديثات
يحتفظ المستقل بنسخة احتياطية قبل كل تحديث. وإذا كسر التحديث الموقع يستعيد المستقل النسخة ويخبر العميل. ولا يضمن المستقل أن تظل إضافة خارجية تعمل دائماً بعد أن يغيّرها صانعها.

7. ما لا تتعهد به الخطة
لا يتعهد المستقل بأن الموقع لن يتوقف أو لن يتعرض لهجوم أو سيحتل مرتبة معينة في نتائج البحث. وأعطال الاستضافة والإضافات التي سببها الآخرون خارج الخطة، لكن المستقل يساعد العميل في إبلاغها.

8. المدة الدنيا والإشعار
تستمر الخطة مدة أولية هي ثلاثة أشهر، ثم تتجدد شهراً بشهر. ويجوز لأي طرف إنهاؤها بإشعار كتابي قبل 30 يوماً.

9. التأخر في الدفع
إذا تأخرت فاتورة أكثر من عشرة أيام جاز للمستقل إيقاف الخطة حتى تُدفع. {{lateFee}}

10. الملكية
العمل المدفوع بموجب الخطة ملك للعميل. ويحتفظ المستقل بأدواته وأساليبه.

11. المسؤولية
لا يتحمل المستقل الخسائر غير المباشرة مثل المبيعات الضائعة أثناء توقف الموقع. وتقتصر مسؤوليته الإجمالية في أي شهر على رسوم ذلك الشهر.

12. القانون
تخضع هذه الخطة لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المستقل: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'translation-services',
    groupId: 'project',
    titleEn: 'Translation and editing agreement',
    titleAr: 'عقد ترجمة وتدقيق لغوي',
    summaryEn:
        'For translation, proofreading and subtitling: word counts, source quality, terminology and corrections.',
    summaryAr:
        'للترجمة والتدقيق اللغوي وترجمة الشاشة: عدد الكلمات وجودة النص الأصلي والمصطلحات والتصحيحات.',
    bodyEn: '''
TRANSLATION AND EDITING AGREEMENT

This agreement is made on {{start}} between {{freelancer}} ("the Translator") and {{client}} ("the Client").

1. The job
The Translator will deliver {{scope}} for "{{project}}". The source files the Client sends on or before the start date define the job. Text added later is a new job.

2. Fee
The fee is {{fee}}. It is based on the word count of the source files, counted by the Translator's usual tool. If the final count is more than 10% above the estimate, the Translator will tell the Client before going on. {{deposit}}

3. Payment
Invoices are payable {{terms}}. For a long job the Translator may invoice in parts as each part is delivered.

4. Source text
The Client is responsible for the quality of the source text. If the text is unclear, unfinished or full of errors, the Translator will ask questions. Time spent on a source that keeps changing is charged as extra.

5. Terminology and style
The Client will send glossaries and style guides before work starts. If there are none, the Translator will choose normal terms for the field and keep them the same throughout.

6. Delivery
The Translator will deliver by {{deadline}} in the file format agreed. Delivery dates assume the Client sends complete files and answers questions within two working days.

7. Corrections
The Client may report real mistakes, that is errors of meaning, omissions or spelling, within 14 days of delivery. The Translator will fix them at no charge. A change of preferred wording is a revision and counts against {{revisions}}.

8. Confidentiality
The Translator will keep the source text and the translation private, will not put them into public online tools, and will delete the files 30 days after the final invoice is paid unless the Client asks to keep them longer.

9. Credit and ownership
When the Client has paid in full, the Client owns the translation. The Translator may mention the job in a client list without showing its content, unless the Client objects.

10. No guarantee of outcome
The Translator is responsible for the care and accuracy of the translation. The Translator is not responsible for how it is used, for legal or medical decisions made on it, or for any certification requirement unless it was agreed in writing at the start.

11. Cancellation
If the Client cancels, they pay for the work done to that date.

12. Law
This agreement is governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Translator: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عقد ترجمة وتدقيق لغوي

أُبرم هذا العقد بتاريخ {{start}} بين {{freelancer}} ("المترجم") و{{client}} ("العميل").

1. المهمة
يسلّم المترجم {{scope}} لمشروع "{{project}}". وتحدد الملفات الأصلية التي يرسلها العميل في تاريخ البدء أو قبله حدود المهمة. والنص المضاف لاحقاً مهمة جديدة.

2. الأجر
الأجر هو {{fee}}. ويُحسب على عدد كلمات الملفات الأصلية بأداة العدّ المعتادة لدى المترجم. وإذا زاد العدد النهائي على التقدير بأكثر من 10 بالمئة أخبر المترجم العميل قبل المتابعة. {{deposit}}

3. الدفع
تُدفع الفواتير {{terms}}. وفي المهام الطويلة يجوز للمترجم أن يفوتر على أجزاء عند تسليم كل جزء.

4. النص الأصلي
العميل مسؤول عن جودة النص الأصلي. فإذا كان النص غامضاً أو غير مكتمل أو كثير الأخطاء سأل المترجم أسئلة. ويُحاسَب الوقت الذي يضيع على نص يتغير باستمرار كعمل إضافي.

5. المصطلحات والأسلوب
يرسل العميل قوائم المصطلحات وأدلة الأسلوب قبل بدء العمل. وإن لم توجد اختار المترجم المصطلحات المعتادة في المجال والتزم بها في النص كله.

6. التسليم
يسلّم المترجم بتاريخ {{deadline}} بصيغة الملف المتفق عليها. وتفترض مواعيد التسليم أن العميل يرسل الملفات كاملة ويجيب عن الأسئلة خلال يومي عمل.

7. التصحيحات
يجوز للعميل الإبلاغ عن الأخطاء الحقيقية، أي أخطاء المعنى أو الحذف أو الإملاء، خلال 14 يوماً من التسليم. ويصححها المترجم دون مقابل. أما تغيير الصياغة المفضلة فمراجعة تُحسب من {{revisions}}.

8. السرية
يحفظ المترجم النص الأصلي والترجمة سرّاً، ولا يضعهما في أدوات عامة على الإنترنت، ويحذف الملفات بعد دفع الفاتورة الأخيرة بـ30 يوماً ما لم يطلب العميل إبقاءها مدة أطول.

9. الإشارة والملكية
بعد أن يدفع العميل كاملاً يملك الترجمة. ويجوز للمترجم ذكر المهمة في قائمة عملائه دون عرض محتواها، ما لم يعترض العميل.

10. لا ضمان للنتيجة
المترجم مسؤول عن عناية الترجمة ودقتها. وليس مسؤولاً عن كيفية استخدامها ولا عن قرارات قانونية أو طبية بُنيت عليها ولا عن أي شرط توثيق رسمي ما لم يُتفق عليه كتابةً في البداية.

11. الإلغاء
إذا ألغى العميل المهمة دفع مقابل العمل المنجز حتى ذلك التاريخ.

12. القانون
يخضع هذا العقد لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المترجم: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'virtual-assistant',
    groupId: 'ongoing',
    titleEn: 'Virtual assistant agreement',
    titleAr: 'عقد مساعد افتراضي',
    summaryEn:
        'For ongoing admin support: hours, tasks, tools, access to accounts and a clear way to stop.',
    summaryAr:
        'لدعم إداري مستمر: الساعات والمهام والأدوات والوصول إلى الحسابات وطريقة واضحة للإنهاء.',
    bodyEn: '''
VIRTUAL ASSISTANT AGREEMENT

This agreement starts on {{start}} between {{freelancer}} ("the Assistant") and {{client}} ("the Client") for "{{project}}".

1. Tasks
The Assistant will do the following tasks: {{scope}}. Other tasks are added by a written message from the Client that the Assistant accepts.

2. Hours and availability
The fee covers the hours stated in clause 3. The Assistant works during the agreed working hours and answers messages within one working day. Work outside those hours is only done when agreed first and may cost more.

3. Fee
The fee is {{fee}}. Invoices are issued monthly and payable {{terms}}. Hours not used in a month do not carry over unless agreed in writing. Time over the agreed hours is billed at the same hourly rate once the Client has approved it.

4. Tools and accounts
The Client provides the software and accounts the tasks need and gives access by a password manager or a shared login where the service allows it. The Assistant will not share these logins and will not use them for anything but the Client's tasks.

5. Records
The Assistant will keep a simple log of tasks and hours and send it with each invoice.

6. Confidentiality and data
The Assistant will keep all information about the Client, their customers and their business private, will not copy it to personal accounts, and will return or delete it when this agreement ends.

7. Independent work
The Assistant is not an employee. The Assistant chooses how and where to work, supplies their own equipment and pays their own tax. The Assistant may work for other clients, but will not take on work for a direct competitor of the Client while this agreement runs without asking first.

8. Decisions and spending
The Assistant will not sign contracts, spend money or send messages that commit the Client without clear written approval. When the Client does give approval, the Client is responsible for the result.

9. Notice
Either side may end this agreement with 14 days' written notice. During notice the Assistant will hand over all work in progress, logins and files.

10. Late payment
If an invoice is more than seven days late the Assistant may pause work until it is paid. {{lateFee}}

11. Law
This agreement is governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Assistant: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عقد مساعد افتراضي

يبدأ هذا العقد بتاريخ {{start}} بين {{freelancer}} ("المساعد") و{{client}} ("العميل") لمشروع "{{project}}".

1. المهام
ينفذ المساعد المهام التالية: {{scope}}. وتُضاف مهام أخرى برسالة كتابية من العميل يقبلها المساعد.

2. الساعات والتوفر
يغطي الأجر الساعات المذكورة في البند 3. ويعمل المساعد في ساعات العمل المتفق عليها ويرد على الرسائل خلال يوم عمل. ولا يُنجز عمل خارج هذه الساعات إلا باتفاق مسبق وقد يُكلف أكثر.

3. الأجر
الأجر هو {{fee}}. وتصدر الفواتير شهرياً وتُدفع {{terms}}. والساعات غير المستخدمة في شهر لا تُرحَّل إلا باتفاق كتابي. والوقت الزائد على الساعات المتفق عليها يُحاسَب بسعر الساعة نفسه بعد موافقة العميل عليه.

4. الأدوات والحسابات
يوفّر العميل البرامج والحسابات التي تحتاجها المهام، ويمنح الوصول عبر مدير كلمات مرور أو دخول مشترك حيث تسمح الخدمة. ولا يشارك المساعد بيانات الدخول هذه ولا يستخدمها في غير مهام العميل.

5. السجلات
يحتفظ المساعد بسجل بسيط للمهام والساعات ويرسله مع كل فاتورة.

6. السرية والبيانات
يحفظ المساعد كل المعلومات عن العميل وعملائه وعمله سرّاً، ولا ينسخها إلى حسابات شخصية، ويعيدها أو يحذفها عند انتهاء العقد.

7. العمل المستقل
المساعد ليس موظفاً. فهو يختار كيف ومتى وأين يعمل، ويوفّر معداته ويدفع ضرائبه. ويجوز له العمل لعملاء آخرين، لكنه لا يقبل عملاً لمنافس مباشر للعميل أثناء سريان العقد دون أن يسأل أولاً.

8. القرارات والإنفاق
لا يوقّع المساعد عقوداً ولا ينفق مالاً ولا يرسل رسائل تلزم العميل دون موافقة كتابية واضحة. وحين يوافق العميل يتحمل مسؤولية النتيجة.

9. الإشعار
يجوز لأي طرف إنهاء العقد بإشعار كتابي قبل 14 يوماً. وخلال مدة الإشعار يسلّم المساعد كل الأعمال الجارية وبيانات الدخول والملفات.

10. التأخر في الدفع
إذا تأخرت فاتورة أكثر من سبعة أيام جاز للمساعد إيقاف العمل حتى تُدفع. {{lateFee}}

11. القانون
يخضع هذا العقد لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المساعد: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
];
