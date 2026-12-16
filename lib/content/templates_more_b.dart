import '../models.dart';

/// More contracts, batch B: sessions, audio, marketing and licensing.
const List<ContractTemplate> templatesB = [
  ContractTemplate(
    id: 'coaching-tutoring',
    groupId: 'ongoing',
    titleEn: 'Coaching or tutoring agreement',
    titleAr: 'عقد تدريب أو دروس خصوصية',
    summaryEn:
        'For paid sessions with a client or student: booking, missed sessions, no promised results and privacy.',
    summaryAr:
        'لجلسات مدفوعة مع عميل أو طالب: الحجز والجلسات الفائتة وعدم الوعد بنتائج والخصوصية.',
    bodyEn: '''
COACHING OR TUTORING AGREEMENT

This agreement starts on {{start}} between {{freelancer}} ("the Coach") and {{client}} ("the Client") for "{{project}}".

1. The service
The Coach will provide {{scope}}. Each session is held by video, phone or in person as agreed, and lasts the time stated in the booking.

2. Fee and packages
The fee is {{fee}}. {{deposit}} A package of sessions is paid in advance and is used within the time stated in the package. Invoices are payable {{terms}}.

3. Booking
Sessions are booked in advance. Either side may move a session if they give at least 24 hours' notice. The new time is agreed by message.

4. Missed and late sessions
A session cancelled with less than 24 hours' notice, or missed without notice, is charged in full. If the Client is late, the session still ends at its planned time. If the Coach is late or cancels, the Coach offers a new time at no charge.

5. No promised results
The Coach will bring care, knowledge and preparation. Results depend on the Client's effort and circumstances, so the Coach cannot promise a particular outcome, grade, income or result.

6. What this is not
This service is not medical, psychological, legal or financial advice. If the Client needs that kind of help, the Coach will say so and suggest the right professional.

7. Client commitments
The Client will come prepared, do the agreed tasks between sessions and be honest about what is and is not working. The Client is responsible for their own decisions.

8. Privacy
What is said in a session stays between the two people. The Coach will not record a session without the Client's permission and will not share it, except where the law requires it or where someone is at risk of serious harm.

9. Materials
Worksheets, templates and recordings the Coach makes are for the Client's own use and may not be shared or resold without permission.

10. Packages and refunds
Unused sessions in a package can be used until the end date. After that date they expire without refund, unless the Coach ends the agreement early. If the Coach ends it early, the unused part of the package is refunded.

11. Ending
Either side may stop by telling the other in writing. Sessions already held are paid for.

12. Law
This agreement is governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Coach: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عقد تدريب أو دروس خصوصية

يبدأ هذا العقد بتاريخ {{start}} بين {{freelancer}} ("المدرّب") و{{client}} ("العميل") لمشروع "{{project}}".

1. الخدمة
يقدّم المدرّب {{scope}}. وتُعقد كل جلسة بالفيديو أو الهاتف أو حضورياً حسب الاتفاق، وتستمر المدة المذكورة في الحجز.

2. الأجر والباقات
الأجر هو {{fee}}. {{deposit}} وتُدفع باقة الجلسات مقدماً وتُستخدم خلال المدة المذكورة في الباقة. وتُدفع الفواتير {{terms}}.

3. الحجز
تُحجز الجلسات مسبقاً. ويجوز لأي طرف تأجيل جلسة إذا أخطر الآخر قبلها بـ24 ساعة على الأقل، ويُتفق على الموعد الجديد بالمراسلة.

4. الجلسات الفائتة والمتأخرة
الجلسة التي تُلغى قبل موعدها بأقل من 24 ساعة أو تفوت دون إخطار تُحاسَب كاملة. وإذا تأخر العميل تنتهي الجلسة في وقتها المقرر. وإذا تأخر المدرّب أو ألغى عرض موعداً جديداً دون مقابل.

5. لا وعد بنتائج
يقدّم المدرّب العناية والمعرفة والتحضير. والنتائج تعتمد على جهد العميل وظروفه، فلا يستطيع المدرّب أن يعد بنتيجة أو درجة أو دخل معين.

6. ما لا تمثله الخدمة
هذه الخدمة ليست استشارة طبية أو نفسية أو قانونية أو مالية. وإذا احتاج العميل إلى هذا النوع من المساعدة قال المدرّب ذلك واقترح المختص المناسب.

7. التزامات العميل
يحضر العميل مستعداً وينفذ المهام المتفق عليها بين الجلسات ويكون صريحاً بشأن ما ينجح وما لا ينجح. والعميل مسؤول عن قراراته.

8. الخصوصية
ما يُقال في الجلسة يبقى بين الشخصين. ولا يسجل المدرّب جلسة دون إذن العميل، ولا يشاركها إلا إذا أوجب القانون ذلك أو كان أحد في خطر جسيم.

9. المواد
أوراق العمل والقوالب والتسجيلات التي يعدها المدرّب لاستخدام العميل وحده، ولا تُشارك ولا تُباع دون إذن.

10. الباقات والاسترداد
يمكن استخدام الجلسات غير المستخدمة في الباقة حتى تاريخ انتهائها، وبعده تسقط دون استرداد، إلا إذا أنهى المدرّب العقد مبكراً. وفي هذه الحالة يُرد الجزء غير المستخدم من الباقة.

11. الإنهاء
يجوز لأي طرف التوقف بإخطار الآخر كتابةً. والجلسات التي عُقدت تُدفع.

12. القانون
يخضع هذا العقد لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المدرّب: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'voiceover-audio',
    groupId: 'project',
    titleEn: 'Voice-over and audio production agreement',
    titleAr: 'عقد تعليق صوتي وإنتاج صوتي',
    summaryEn:
        'For voice, music, podcast editing or sound design: usage rights, takes, pickups and master files.',
    summaryAr:
        'للتعليق الصوتي أو الموسيقى أو مونتاج البودكاست أو تصميم الصوت: حقوق الاستخدام والتسجيلات والتعديلات والملفات النهائية.',
    bodyEn: '''
VOICE-OVER AND AUDIO PRODUCTION AGREEMENT

This agreement is made on {{start}} between {{freelancer}} ("the Artist") and {{client}} ("the Client").

1. The job
The Artist will produce {{scope}} for "{{project}}". The script, brief and reference files sent before the start date define the job.

2. Fee
The fee is {{fee}}. {{deposit}} Invoices are payable {{terms}}.

3. Usage
The fee covers the use described in the brief: where the audio will be heard, in which countries, in which languages and for how long. Any other use, such as a new medium, a wider region, paid advertising or a longer term, needs a new licence and a new fee agreed in writing.

4. Script and approvals
The Client is responsible for the script, including the correct spelling of names and any claims it makes. The Client will approve the script before recording. Changes to an approved script are billed as new work.

5. Takes and pickups
The Artist will give a first take and {{revisions}}. A pickup is the re-recording of a line that was recorded as scripted but that the Client now wants to change. Fixing a technical fault in the Artist's own recording is free.

6. Delivery
The Artist will deliver by {{deadline}} in the format and quality named in the brief. The master files are delivered after payment.

7. Voice and likeness
The Artist's voice is the Artist's own. The Client may not use the recording to train, clone or imitate the voice with software, or create a synthetic version of it. No other voice or edit may be passed off as the Artist's.

8. Credit
The Client will credit the Artist where credits are normal, unless agreed otherwise in writing.

9. Copies and raw files
The Artist keeps raw takes and project files and may delete them after 90 days. The Artist may keep a copy of the final work for their own demo reel, unless the Client asks in writing for it to stay private until release.

10. Cancellation
If the Client cancels after recording has started, they pay for all recording and editing done and the studio time booked.

11. Law
This agreement is governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Artist: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عقد تعليق صوتي وإنتاج صوتي

أُبرم هذا العقد بتاريخ {{start}} بين {{freelancer}} ("الفنان") و{{client}} ("العميل").

1. المهمة
ينتج الفنان {{scope}} لمشروع "{{project}}". ويحدد النص والتوجيهات وملفات المرجع المرسلة قبل تاريخ البدء حدود المهمة.

2. الأجر
الأجر هو {{fee}}. {{deposit}} وتُدفع الفواتير {{terms}}.

3. الاستخدام
يغطي الأجر الاستخدام الموصوف في التوجيهات: أين سيُسمع الصوت وفي أي دول وبأي لغات ولأي مدة. وأي استخدام آخر، مثل وسيلة جديدة أو منطقة أوسع أو إعلان مدفوع أو مدة أطول، يحتاج ترخيصاً جديداً وأجراً جديداً يُتفق عليهما كتابةً.

4. النص والموافقات
العميل مسؤول عن النص، بما في ذلك صحة كتابة الأسماء وأي ادعاءات فيه. ويعتمد العميل النص قبل التسجيل. وتُحاسَب التغييرات على نص معتمد كعمل جديد.

5. التسجيلات والتعديلات
يقدّم الفنان تسجيلاً أول و{{revisions}}. والتعديل هنا إعادة تسجيل سطر سُجّل كما في النص لكن العميل يريد الآن تغييره. أما إصلاح عطل تقني في تسجيل الفنان نفسه فمجاني.

6. التسليم
يسلّم الفنان بتاريخ {{deadline}} بالصيغة والجودة المذكورتين في التوجيهات. وتُسلَّم الملفات النهائية بعد الدفع.

7. الصوت والهوية
صوت الفنان ملك له. ولا يجوز للعميل استخدام التسجيل لتدريب برنامج على الصوت أو استنساخه أو تقليده أو إنشاء نسخة اصطناعية منه. ولا يجوز تقديم أي صوت أو تعديل آخر على أنه صوت الفنان.

8. الإشارة
يذكر العميل اسم الفنان حيث جرت العادة بذكر الأسماء، ما لم يُتفق كتابةً على غير ذلك.

9. النسخ والملفات الخام
يحتفظ الفنان بالتسجيلات الخام وملفات المشروع ويجوز له حذفها بعد 90 يوماً. ويجوز له الاحتفاظ بنسخة من العمل النهائي لعرضه في نماذج أعماله، إلا إذا طلب العميل كتابةً إبقاءه خاصاً حتى الإصدار.

10. الإلغاء
إذا ألغى العميل بعد بدء التسجيل دفع مقابل كل التسجيل والمونتاج المنجز ووقت الاستوديو المحجوز.

11. القانون
يخضع هذا العقد لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

الفنان: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'marketing-seo',
    groupId: 'ongoing',
    titleEn: 'Marketing and search optimisation agreement',
    titleAr: 'عقد تسويق وتحسين محركات البحث',
    summaryEn:
        'For ads management, SEO and campaigns: what you do, what you cannot promise, ad spend and reports.',
    summaryAr:
        'لإدارة الإعلانات وتحسين محركات البحث والحملات: ما تفعله وما لا تستطيع الوعد به والإنفاق الإعلاني والتقارير.',
    bodyEn: '''
MARKETING AND SEARCH OPTIMISATION AGREEMENT

This agreement starts on {{start}} between {{freelancer}} ("the Marketer") and {{client}} ("the Client") for "{{project}}".

1. The service
The Marketer will provide {{scope}}. Work not on this list is extra and quoted before it starts.

2. Fee
The Marketer's fee is {{fee}}. {{deposit}} Invoices are payable {{terms}}. The fee is for the Marketer's work and does not include advertising spend or software.

3. Ad spend
Advertising budgets are paid by the Client directly to the platform from the Client's own account. The Marketer will not spend above the agreed budget without written approval. The Marketer is not responsible for spend the Client approved.

4. No promised results
Search rankings, traffic, leads and sales depend on many things the Marketer does not control, such as competitors, platform rules, the product and the website. The Marketer will work with care and skill, and cannot promise a result, a ranking or a return on spend.

5. Access
The Client gives the Marketer the access needed and keeps ownership of every account, page and profile. The Marketer will not set anything up in their own name that the Client should own.

6. Reports
The Marketer will send a short report each month: what was done, the numbers that matter and the next step. A call to review it is held when the Client asks.

7. Client approvals
The Client will approve campaign plans, copy and images within three working days. Where approval is late the plan runs late, and the fee does not change.

8. Rules and honest claims
The Marketer will follow the rules of each platform and of the law on advertising. The Client is responsible for the truth of claims about their product and for holding the licences and rights for the material they supply. The Marketer will not use fake reviews, bought links or any method that breaks a platform's rules.

9. Content and ownership
Content the Marketer writes or designs for the Client belongs to the Client after payment. The Marketer keeps their methods, templates and general knowledge.

10. Minimum term and notice
The service runs for an initial three months and then month by month. Either side may end it with 30 days' written notice.

11. Confidentiality
Each side keeps the other's private business information private.

12. Law
This agreement is governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Marketer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عقد تسويق وتحسين محركات البحث

يبدأ هذا العقد بتاريخ {{start}} بين {{freelancer}} ("المسوّق") و{{client}} ("العميل") لمشروع "{{project}}".

1. الخدمة
يقدّم المسوّق {{scope}}. وما لا يرد في هذه القائمة عمل إضافي يُسعَّر قبل بدئه.

2. الأجر
أجر المسوّق هو {{fee}}. {{deposit}} وتُدفع الفواتير {{terms}}. والأجر مقابل عمل المسوّق ولا يشمل الإنفاق الإعلاني أو البرامج.

3. الإنفاق الإعلاني
يدفع العميل ميزانيات الإعلان مباشرة إلى المنصة من حسابه. ولا ينفق المسوّق أكثر من الميزانية المتفق عليها دون موافقة كتابية. ولا يتحمل المسوّق مسؤولية الإنفاق الذي وافق عليه العميل.

4. لا وعد بنتائج
تعتمد ترتيبات البحث والزيارات والعملاء المحتملون والمبيعات على أمور كثيرة لا يتحكم فيها المسوّق، مثل المنافسين وقواعد المنصات والمنتج والموقع. ويعمل المسوّق بعناية ومهارة، ولا يستطيع أن يعد بنتيجة أو ترتيب أو عائد على الإنفاق.

5. الوصول
يمنح العميل المسوّق الوصول اللازم ويحتفظ بملكية كل حساب وصفحة وملف تعريف. ولا يُنشئ المسوّق باسمه شيئاً ينبغي أن يملكه العميل.

6. التقارير
يرسل المسوّق تقريراً قصيراً كل شهر: ما أُنجز، والأرقام المهمة، والخطوة التالية. وتُعقد مكالمة لمراجعته حين يطلب العميل.

7. موافقات العميل
يعتمد العميل خطط الحملات والنصوص والصور خلال ثلاثة أيام عمل. وإذا تأخرت الموافقة تأخرت الخطة ولا يتغير الأجر.

8. القواعد والادعاءات الصادقة
يلتزم المسوّق بقواعد كل منصة وبقانون الإعلان. والعميل مسؤول عن صدق ادعاءاته بشأن منتجه وعن امتلاكه التراخيص والحقوق للمواد التي يقدمها. ولا يستخدم المسوّق تقييمات مزيفة ولا روابط مشتراة ولا أي أسلوب يخالف قواعد المنصة.

9. المحتوى والملكية
المحتوى الذي يكتبه المسوّق أو يصممه للعميل يصبح ملكاً للعميل بعد الدفع. ويحتفظ المسوّق بأساليبه وقوالبه ومعرفته العامة.

10. المدة الدنيا والإشعار
تستمر الخدمة مدة أولية هي ثلاثة أشهر ثم تتجدد شهراً بشهر. ويجوز لأي طرف إنهاؤها بإشعار كتابي قبل 30 يوماً.

11. السرية
يحفظ كل طرف معلومات الآخر التجارية الخاصة سرّاً.

12. القانون
يخضع هذا العقد لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المسوّق: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'license-agreement',
    groupId: 'special',
    titleEn: 'Work licence agreement',
    titleAr: 'عقد ترخيص استخدام عمل',
    summaryEn:
        'When you keep ownership and let a client use your work: scope, term, territory and fee for the licence.',
    summaryAr:
        'حين تحتفظ بملكية عملك وتسمح لعميل باستخدامه: النطاق والمدة والمنطقة ورسوم الترخيص.',
    bodyEn: '''
WORK LICENCE AGREEMENT

This agreement is made on {{start}} between {{freelancer}} ("the Creator") and {{client}} ("the Licensee").

1. The work
The Creator owns the work described as {{scope}}, created for or linked to "{{project}}" (the "Work"). This agreement does not sell the Work. It gives the Licensee a licence to use it.

2. The licence
The Creator gives the Licensee a licence to use the Work for the purpose, in the places and for the length of time set out in the notes below. The licence is non-exclusive unless it says it is exclusive. The Licensee may not sub-license, sell or give the Work to anyone else, or change it in a way that harms the Creator's reputation.

3. Fee
The Licensee will pay {{fee}} for the licence. {{deposit}} Invoices are payable {{terms}}. The licence starts when the fee is paid in full.

4. Term
The licence lasts from the start date until {{deadline}}. If it needs to continue, the sides will agree a renewal and a fee before it ends. When the licence ends, the Licensee will stop using the Work.

5. Credit
The Licensee will credit the Creator in the way agreed in the notes, wherever the Work is shown.

6. Reserved rights
Everything not named in this licence stays with the Creator. This includes the right to use the Work for the Creator's own purposes and to license it to others, unless the licence is exclusive.

7. Warranty
The Creator promises that they created the Work or hold the rights to license it, and that to their knowledge it does not infringe anyone's rights. The Creator is not responsible for what the Licensee does with the Work beyond the licence.

8. Breach
If the Licensee uses the Work beyond this licence, the Creator may charge a fee at the Creator's normal rate for that extra use and may end the licence by giving written notice.

9. Ending early
Either side may end the licence with 30 days' written notice if the other is in breach and does not fix it in that time. Fees already paid are not refunded, unless the Creator is the one in breach.

10. Law
This agreement is governed by the law of {{jurisdiction}}.

Notes on use, territory and credit:
{{notes}}

SIGNED

Creator: ______________________  {{freelancer}}  Date: ____________

Licensee: _______________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عقد ترخيص استخدام عمل

أُبرم هذا العقد بتاريخ {{start}} بين {{freelancer}} ("المبدع") و{{client}} ("المرخَّص له").

1. العمل
يملك المبدع العمل الموصوف بأنه {{scope}}، المنجز لمشروع "{{project}}" أو المرتبط به ("العمل"). ولا يبيع هذا العقد العمل، بل يمنح المرخَّص له ترخيصاً باستخدامه.

2. الترخيص
يمنح المبدع المرخَّص له ترخيصاً باستخدام العمل للغرض وفي الأماكن وللمدة المبينة في الملاحظات أدناه. والترخيص غير حصري ما لم يُنص على أنه حصري. ولا يجوز للمرخَّص له إعادة الترخيص أو بيع العمل أو إعطاؤه لغيره أو تعديله بما يضر بسمعة المبدع.

3. الرسوم
يدفع المرخَّص له {{fee}} مقابل الترخيص. {{deposit}} وتُدفع الفواتير {{terms}}. ويبدأ الترخيص عند دفع الرسوم كاملة.

4. المدة
يستمر الترخيص من تاريخ البدء حتى {{deadline}}. وإذا احتيج إلى استمراره اتفق الطرفان على التجديد والرسوم قبل انتهائه. وعند انتهاء الترخيص يتوقف المرخَّص له عن استخدام العمل.

5. الإشارة
يذكر المرخَّص له اسم المبدع بالطريقة المتفق عليها في الملاحظات حيثما عُرض العمل.

6. الحقوق المحفوظة
كل ما لم يُذكر في هذا الترخيص يبقى للمبدع. ويشمل ذلك حقه في استخدام العمل لأغراضه وترخيصه لغيره، ما لم يكن الترخيص حصرياً.

7. الضمان
يتعهد المبدع بأنه أنشأ العمل أو يملك حق ترخيصه، وبأنه لا ينتهك حقوق أحد على حد علمه. ولا يتحمل المسؤولية عما يفعله المرخَّص له بالعمل خارج الترخيص.

8. المخالفة
إذا استخدم المرخَّص له العمل خارج هذا الترخيص جاز للمبدع أن يحاسبه بسعره المعتاد على ذلك الاستخدام الإضافي، وأن ينهي الترخيص بإشعار كتابي.

9. الإنهاء المبكر
يجوز لأي طرف إنهاء الترخيص بإشعار كتابي قبل 30 يوماً إذا أخلّ الآخر ولم يصلح الإخلال في هذه المدة. ولا تُرد الرسوم المدفوعة، إلا إذا كان المبدع هو المخل.

10. القانون
يخضع هذا العقد لقانون {{jurisdiction}}.

ملاحظات الاستخدام والمنطقة والإشارة:
{{notes}}

التوقيعات

المبدع: ______________________  {{freelancer}}  التاريخ: ____________

المرخَّص له: _______________________  {{client}}  التاريخ: ____________
''',
  ),
];
