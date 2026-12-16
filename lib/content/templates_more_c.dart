import '../models.dart';

/// More contracts, batch C: framework, trial, quote and exit documents.
const List<ContractTemplate> templatesC = [
  ContractTemplate(
    id: 'master-services',
    groupId: 'ongoing',
    titleEn: 'Master services agreement',
    titleAr: 'اتفاقية خدمات إطارية',
    summaryEn:
        'One set of terms for a client you will work with many times. Each job then needs only a short statement of work.',
    summaryAr:
        'شروط واحدة لعميل ستعمل معه مرات كثيرة. وكل مهمة بعدها تحتاج بياناً قصيراً للعمل فقط.',
    bodyEn: '''
MASTER SERVICES AGREEMENT

This agreement is made on {{start}} between {{freelancer}} ("the Freelancer") and {{client}} ("the Client").

1. How this agreement works
This agreement sets the terms for all work the Freelancer does for the Client. Each job is described in a short written statement of work that names the work, the fee, the dates and any special terms. If a statement of work and this agreement disagree, the statement of work wins for that job only.

2. Jobs
The first job is {{scope}} for "{{project}}". Further jobs begin when both sides sign or confirm by email a new statement of work.

3. Fees and payment
Fees are set in each statement of work. If none is stated, the Freelancer's current rates apply: {{fee}}. Invoices are payable {{terms}}. {{lateFee}}

4. Changes
Changes to a job are agreed in writing before the work is done. The Freelancer states the effect on fee and dates.

5. Client duties
The Client will give the materials, access and decisions each job needs on time. Delay by the Client moves the dates by the same time.

6. Ownership
On full payment for a job, the Client owns the final deliverables of that job. The Freelancer keeps their tools, methods, drafts and unused ideas, and may show the work in a portfolio unless the Client objects in writing.

7. Confidentiality
Each side keeps the other's non-public information private, during this agreement and for three years after it ends.

8. Independent contractor
The Freelancer is an independent contractor. They choose how to do the work, use their own equipment and pay their own taxes. Nothing in this agreement creates employment, partnership or agency.

9. Liability
Neither side is liable for indirect loss. The Freelancer's liability for any job is limited to the fee for that job.

10. Ending
Either side may end this agreement with 30 days' written notice. Jobs in progress continue under this agreement unless both sides agree to stop them. The Client pays for all work done to the end date.

11. Law and disputes
This agreement is governed by the law of {{jurisdiction}}. The sides will first try to settle any dispute by discussion, then by mediation, before going to court.

12. Whole agreement
This agreement and each signed statement of work are the whole agreement. A change is valid only in writing.

{{notes}}

SIGNED

Freelancer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية خدمات إطارية

أُبرمت هذه الاتفاقية بتاريخ {{start}} بين {{freelancer}} ("المستقل") و{{client}} ("العميل").

1. كيف تعمل هذه الاتفاقية
تضع هذه الاتفاقية شروط كل عمل ينجزه المستقل للعميل. وتُوصف كل مهمة في بيان عمل مكتوب قصير يذكر العمل والأجر والتواريخ وأي شروط خاصة. وإذا تعارض بيان العمل مع هذه الاتفاقية فالأولوية لبيان العمل في تلك المهمة وحدها.

2. المهام
المهمة الأولى هي {{scope}} لمشروع "{{project}}". وتبدأ المهام التالية حين يوقّع الطرفان بيان عمل جديداً أو يؤكدانه بالبريد الإلكتروني.

3. الأجور والدفع
تُحدد الأجور في كل بيان عمل. وإن لم تُذكر فتسري أسعار المستقل الحالية: {{fee}}. وتُدفع الفواتير {{terms}}. {{lateFee}}

4. التغييرات
تُتفق التغييرات على المهمة كتابةً قبل تنفيذها. ويذكر المستقل أثرها على الأجر والتواريخ.

5. التزامات العميل
يقدّم العميل المواد والوصول والقرارات التي تحتاجها كل مهمة في وقتها. وتأخر العميل يؤخر التواريخ بالمدة نفسها.

6. الملكية
عند الدفع الكامل لمهمة يملك العميل مخرجاتها النهائية. ويحتفظ المستقل بأدواته وأساليبه ومسوداته وأفكاره غير المستخدمة، ويجوز له عرض العمل في معرض أعماله ما لم يعترض العميل كتابةً.

7. السرية
يحفظ كل طرف معلومات الآخر غير العلنية سرّاً، أثناء هذه الاتفاقية ولمدة ثلاث سنوات بعد انتهائها.

8. العمل كمتعاقد مستقل
المستقل متعاقد مستقل. فهو يختار كيف ينفذ العمل ويستخدم معداته ويدفع ضرائبه. ولا ينشئ هذا الاتفاق علاقة عمل أو شراكة أو وكالة.

9. المسؤولية
لا يتحمل أي طرف الخسائر غير المباشرة. وتقتصر مسؤولية المستقل عن أي مهمة على أجر تلك المهمة.

10. الإنهاء
يجوز لأي طرف إنهاء هذه الاتفاقية بإشعار كتابي قبل 30 يوماً. وتستمر المهام الجارية بموجبها ما لم يتفق الطرفان على إيقافها. ويدفع العميل مقابل كل العمل المنجز حتى تاريخ الانتهاء.

11. القانون والخلافات
تخضع هذه الاتفاقية لقانون {{jurisdiction}}. ويحاول الطرفان تسوية أي خلاف بالحوار أولاً ثم بالوساطة قبل اللجوء إلى المحكمة.

12. كامل الاتفاق
هذه الاتفاقية وكل بيان عمل موقّع هما كامل الاتفاق. ولا يصح أي تعديل إلا كتابةً.

{{notes}}

التوقيعات

المستقل: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'statement-of-work',
    groupId: 'project',
    titleEn: 'Statement of work',
    titleAr: 'بيان عمل',
    summaryEn:
        'A one-job attachment to a master agreement: the work, the dates, the fee and what counts as done.',
    summaryAr:
        'ملحق لمهمة واحدة يتبع اتفاقية إطارية: العمل والتواريخ والأجر وما يعدّ منجزاً.',
    bodyEn: '''
STATEMENT OF WORK

Dated {{start}}. Between {{freelancer}} ("the Freelancer") and {{client}} ("the Client"). This statement of work is under the master services agreement between the two, and its terms apply.

1. The job
Project: {{project}}.

2. What will be delivered
{{scope}}

3. What is not included
Anything not written in clause 2. Extra work is quoted and agreed in writing before it starts.

4. Dates
Start: {{start}}. Delivery: {{deadline}}. Dates assume the Client's materials and replies arrive on time.

5. Fee
{{fee}}. {{deposit}} Payment is {{terms}}.

6. What counts as done
The job is done when the items in clause 2 are delivered and the Client has either approved them or had {{revisions}} and the review time has passed.

7. Client duties
The Client will provide what the job needs and name one person who can give approvals.

8. Special terms
{{notes}}

SIGNED

Freelancer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
بيان عمل

بتاريخ {{start}}. بين {{freelancer}} ("المستقل") و{{client}} ("العميل"). يتبع بيان العمل هذا الاتفاقية الإطارية بين الطرفين وتسري شروطها عليه.

1. المهمة
المشروع: {{project}}.

2. ما سيُسلَّم
{{scope}}

3. ما لا يشمله العمل
أي شيء غير مكتوب في البند 2. والعمل الإضافي يُسعَّر ويُتفق عليه كتابةً قبل بدئه.

4. التواريخ
البدء: {{start}}. التسليم: {{deadline}}. وتفترض التواريخ أن مواد العميل وردوده تصل في وقتها.

5. الأجر
{{fee}}. {{deposit}} والدفع {{terms}}.

6. ما يعدّ منجزاً
تُعدّ المهمة منجزة حين تُسلَّم البنود الواردة في البند 2 ويكون العميل قد اعتمدها أو حصل على {{revisions}} ومضت مدة المراجعة.

7. التزامات العميل
يوفّر العميل ما تحتاجه المهمة ويسمي شخصاً واحداً يملك صلاحية الاعتماد.

8. شروط خاصة
{{notes}}

التوقيعات

المستقل: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'paid-trial',
    groupId: 'special',
    titleEn: 'Paid trial project agreement',
    titleAr: 'عقد مشروع تجريبي مدفوع',
    summaryEn:
        'A small paid first job so both sides can test working together, with a clear way to move on to a bigger one.',
    summaryAr:
        'مهمة أولى صغيرة مدفوعة ليجرب الطرفان العمل معاً، مع طريقة واضحة للانتقال إلى مشروع أكبر.',
    bodyEn: '''
PAID TRIAL PROJECT AGREEMENT

This agreement is made on {{start}} between {{freelancer}} ("the Freelancer") and {{client}} ("the Client").

1. Purpose
This is a small paid project so both sides can see how they work together. It is not a free sample and not a promise of future work.

2. The trial work
The Freelancer will deliver {{scope}} for "{{project}}" by {{deadline}}.

3. Fee
The trial fee is {{fee}}. It is paid in full before work starts, or as agreed here: {{deposit}} The fee is paid whether or not the Client decides to continue.

4. Review
The Client will review the trial work within five working days of delivery and say in writing whether they want to continue, and on what terms.

5. Moving on
If the sides go on, they will sign a full agreement. The trial fee is counted against the first invoice only if that is written in the notes below.

6. Ownership
The Client owns the trial deliverables after payment. If the Client does not continue, they may still use what they paid for. The Freelancer keeps ideas, methods and any part not delivered.

7. Revisions
The trial includes {{revisions}}.

8. Confidentiality
Each side keeps the other's private information private.

9. Ending
If either side decides not to go on, the trial ends with delivery and payment. Neither side owes the other anything further.

10. Law
This agreement is governed by the law of {{jurisdiction}}.

Notes:
{{notes}}

SIGNED

Freelancer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عقد مشروع تجريبي مدفوع

أُبرم هذا العقد بتاريخ {{start}} بين {{freelancer}} ("المستقل") و{{client}} ("العميل").

1. الغرض
هذا مشروع صغير مدفوع ليرى الطرفان كيف يعملان معاً. وليس عينة مجانية ولا وعداً بعمل مستقبلي.

2. العمل التجريبي
يسلّم المستقل {{scope}} لمشروع "{{project}}" بتاريخ {{deadline}}.

3. الأجر
أجر التجربة هو {{fee}}. ويُدفع كاملاً قبل بدء العمل، أو كما يُتفق هنا: {{deposit}} ويُدفع الأجر سواء قرر العميل المتابعة أم لا.

4. المراجعة
يراجع العميل العمل التجريبي خلال خمسة أيام عمل من التسليم ويقول كتابةً هل يريد المتابعة وبأي شروط.

5. المتابعة
إذا تابع الطرفان وقّعا اتفاقية كاملة. ولا يُخصم أجر التجربة من أول فاتورة إلا إذا كُتب ذلك في الملاحظات أدناه.

6. الملكية
يملك العميل مخرجات التجربة بعد الدفع. وإن لم يتابع فله أن يستخدم ما دفع ثمنه. ويحتفظ المستقل بأفكاره وأساليبه وأي جزء لم يُسلَّم.

7. المراجعات
تشمل التجربة {{revisions}}.

8. السرية
يحفظ كل طرف معلومات الآخر الخاصة سرّاً.

9. الإنهاء
إذا قرر أي طرف عدم المتابعة تنتهي التجربة بالتسليم والدفع، ولا يدين أحدهما للآخر بشيء بعد ذلك.

10. القانون
يخضع هذا العقد لقانون {{jurisdiction}}.

ملاحظات:
{{notes}}

التوقيعات

المستقل: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'mutual-termination',
    groupId: 'special',
    titleEn: 'Mutual termination and release',
    titleAr: 'اتفاق إنهاء متبادل وإبراء',
    summaryEn:
        'When both sides agree to stop: what is paid, what is handed over, and a line under the matter.',
    summaryAr:
        'حين يتفق الطرفان على التوقف: ما يُدفع وما يُسلَّم، وإغلاق الموضوع نهائياً.',
    bodyEn: '''
MUTUAL TERMINATION AND RELEASE

This agreement is made on {{start}} between {{freelancer}} ("the Freelancer") and {{client}} ("the Client") about the project "{{project}}".

1. Ending
The sides agree to end their agreement for this project on the date above (the "End Date"). Neither side is in breach because of this ending.

2. Work done
The Freelancer completed the following up to the End Date: {{scope}}.

3. Final payment
The Client will pay {{fee}} as the final amount, {{terms}}. This includes all work done up to the End Date. {{deposit}} After this payment, the Client owes nothing more for the project.

4. Handover
When the final payment clears, the Freelancer will give the Client the files and work completed so far. Until then, the Freelancer keeps them.

5. Ownership
The Client owns the work that has been paid for. The Freelancer keeps ownership of everything else, including unfinished work.

6. Confidentiality
The confidentiality terms in the original agreement continue to apply.

7. Release
When the final payment clears, each side releases the other from claims about this project, except claims about this termination agreement itself and any claim that cannot be released by law.

8. No blame
Neither side admits fault. This agreement is only a clean way to stop.

9. Law
This agreement is governed by the law of {{jurisdiction}}.

Notes:
{{notes}}

SIGNED

Freelancer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاق إنهاء متبادل وإبراء

أُبرم هذا الاتفاق بتاريخ {{start}} بين {{freelancer}} ("المستقل") و{{client}} ("العميل") بشأن مشروع "{{project}}".

1. الإنهاء
يتفق الطرفان على إنهاء اتفاقهما بشأن هذا المشروع في التاريخ المذكور أعلاه ("تاريخ الإنهاء"). ولا يُعدّ أي طرف مخلّاً بسبب هذا الإنهاء.

2. العمل المنجز
أنجز المستقل حتى تاريخ الإنهاء ما يلي: {{scope}}.

3. الدفعة الأخيرة
يدفع العميل {{fee}} كمبلغ نهائي {{terms}}. ويشمل ذلك كل العمل المنجز حتى تاريخ الإنهاء. {{deposit}} وبعد هذه الدفعة لا يدين العميل بأي مبلغ آخر عن المشروع.

4. التسليم
عند تحصيل الدفعة الأخيرة يسلّم المستقل العميل الملفات والأعمال المنجزة حتى الآن. وإلى ذلك الحين يحتفظ بها المستقل.

5. الملكية
يملك العميل العمل الذي دُفع ثمنه. ويحتفظ المستقل بملكية كل ما عداه، بما في ذلك العمل غير المكتمل.

6. السرية
تستمر أحكام السرية في الاتفاقية الأصلية سارية.

7. الإبراء
عند تحصيل الدفعة الأخيرة يُبرئ كل طرف الآخر من المطالبات المتعلقة بهذا المشروع، باستثناء المطالبات المتعلقة باتفاق الإنهاء هذا نفسه وأي مطالبة لا يجوز الإبراء منها قانوناً.

8. لا لوم
لا يقرّ أي طرف بالخطأ. وهذا الاتفاق مجرد طريقة نظيفة للتوقف.

9. القانون
يخضع هذا الاتفاق لقانون {{jurisdiction}}.

ملاحظات:
{{notes}}

التوقيعات

المستقل: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'quote-acceptance',
    groupId: 'project',
    titleEn: 'Quote and acceptance',
    titleAr: 'عرض سعر وقبول',
    summaryEn:
        'A one-page quote the client signs to accept: price, scope, timing and the terms that matter most.',
    summaryAr:
        'عرض سعر من صفحة واحدة يوقّعه العميل ليقبل: السعر والنطاق والمدة وأهم الشروط.',
    bodyEn: '''
QUOTE AND ACCEPTANCE

Date: {{start}}. From {{freelancer}} to {{client}}.

1. The job
Project: {{project}}.

2. What you get
{{scope}}

3. Price
{{fee}}. {{deposit}}

4. Timing
Work is planned to finish by {{deadline}}, if materials and approvals arrive on time.

5. Payment
Invoices are payable {{terms}}.

6. Revisions
The price includes {{revisions}}. More rounds are quoted separately.

7. Not included
Anything not listed in clause 2. Extra work is quoted before it starts.

8. Validity
This quote is valid for 14 days from the date above.

9. Key terms
The client owns the final work after full payment. The freelancer keeps their tools and may show the work in a portfolio. If the client cancels, the client pays for the work done. The law of {{jurisdiction}} applies.

10. Accepting
Signing below accepts this quote and these terms as the agreement between the two parties.

{{notes}}

ACCEPTED

Freelancer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
عرض سعر وقبول

التاريخ: {{start}}. من {{freelancer}} إلى {{client}}.

1. المهمة
المشروع: {{project}}.

2. ما ستحصل عليه
{{scope}}

3. السعر
{{fee}}. {{deposit}}

4. المدة
يُخطط لإنهاء العمل بحلول {{deadline}} إذا وصلت المواد والموافقات في وقتها.

5. الدفع
تُدفع الفواتير {{terms}}.

6. المراجعات
يشمل السعر {{revisions}}. وأي جولات إضافية تُسعَّر بشكل منفصل.

7. ما لا يشمله العرض
أي شيء غير مذكور في البند 2. والعمل الإضافي يُسعَّر قبل بدئه.

8. صلاحية العرض
هذا العرض صالح لمدة 14 يوماً من التاريخ أعلاه.

9. الشروط الأساسية
يملك العميل العمل النهائي بعد الدفع الكامل. ويحتفظ المستقل بأدواته ويجوز له عرض العمل في معرض أعماله. وإذا ألغى العميل دفع مقابل العمل المنجز. ويسري قانون {{jurisdiction}}.

10. القبول
يعني التوقيع أدناه قبول هذا العرض وهذه الشروط كاتفاق بين الطرفين.

{{notes}}

تم القبول

المستقل: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
];
