import '../models.dart';
import 'templates_more_a.dart';
import 'templates_more_b.dart';
import 'templates_more_c.dart';
import 'templates_more_d.dart';

/// The contract library. Wording is deliberately plain: a client who can read
/// it is a client who signs it, and a dispute is easier to settle when both
/// sides understood the same sentences.
/// The full library: the original eleven, then the later batches.
const List<ContractTemplate> templates = [
  ...baseTemplates,
  ...templatesA,
  ...templatesB,
  ...templatesC,
  ...templatesD,
];

const List<ContractTemplate> baseTemplates = [
  ContractTemplate(
    id: 'fixed-fee-project',
    groupId: 'project',
    titleEn: 'Fixed-fee project agreement',
    titleAr: 'عقد مشروع بمبلغ ثابت',
    summaryEn: 'The default contract for one defined piece of work at an agreed price.',
    summaryAr: 'العقد الأساسي لعمل محدد بسعر متفق عليه.',
    bodyEn: '''
FREELANCE SERVICES AGREEMENT

This agreement is made on {{start}} between {{freelancer}} ("the Freelancer") and {{client}} ("the Client").

1. The work
The Freelancer will deliver {{scope}} for the project "{{project}}" (the "Work"). Anything not listed here is outside the Work and is handled as a change under clause 5.

2. Fee
The Client will pay {{fee}} for the Work. {{deposit}} The balance is due on delivery.

3. Payment terms
Invoices are payable {{terms}}. Payment is by bank transfer or another method the parties agree in writing. The Freelancer may pause work on overdue invoices after giving five days' written notice, and the delivery date moves by the length of the delay.

4. Revisions
The fee includes {{revisions}}. A revision means a change to work already delivered within the agreed scope. New items, new formats or a changed direction are new work, quoted separately before it starts.

5. Changes
Either party may ask for a change in writing. The Freelancer will state the effect on price and delivery date before doing the work, and neither party is bound to the change until both agree in writing, including by email.

6. Client responsibilities
The Client will provide the materials, access and approvals the Work needs, and will respond to requests for feedback within five working days. Delays in these move the delivery date by the same number of days.

7. Ownership
On receipt of full payment, the Client owns the final deliverables. The Freelancer keeps ownership of drafts, working files, unused concepts and any tools or templates used to produce the Work. The Freelancer may show the Work in a portfolio unless the Client objects in writing.

8. Confidentiality
Each party will keep the other's non-public information confidential and use it only for this project. This survives the end of the agreement.

9. Cancellation
Either party may end this agreement in writing. If the Client ends it, the Client pays for all work done to that date and a cancellation fee of 25% of the remaining fee. If the Freelancer ends it without cause, the Freelancer refunds any fee paid for work not delivered.

10. Warranty
The Freelancer warrants that the Work is original and does not knowingly infringe anyone's rights, and will correct a defect reported within 14 days of delivery at no charge.

11. Liability
Neither party is liable for indirect or consequential loss. The Freelancer's total liability under this agreement is limited to the fee received.

12. Independent contractor
The Freelancer is an independent contractor, not an employee, and is responsible for their own taxes and insurance.

13. Law
This agreement is governed by the law of {{jurisdiction}}. The parties will first try to settle any dispute by discussion in good faith.

14. Whole agreement
This document is the whole agreement between the parties and replaces any earlier discussion. A change is valid only in writing and agreed by both parties.

{{notes}}

SIGNED

Freelancer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية خدمات عمل حر

أُبرمت هذه الاتفاقية بتاريخ {{start}} بين {{freelancer}} ("المستقل") و{{client}} ("العميل").

1. العمل
يقدّم المستقل {{scope}} ضمن مشروع "{{project}}" ("العمل"). أي بند غير مذكور هنا يخرج عن نطاق العمل ويُعالج كتغيير وفق البند 5.

2. الأجر
يدفع العميل {{fee}} مقابل العمل. {{deposit}} ويُستحق الباقي عند التسليم.

3. شروط الدفع
تُدفع الفواتير {{terms}}. ويكون الدفع بتحويل بنكي أو بأي طريقة يتفق عليها الطرفان كتابةً. ويجوز للمستقل إيقاف العمل على الفواتير المتأخرة بعد إشعار كتابي مدته خمسة أيام، ويتأخر تاريخ التسليم بمدة التأخير نفسها.

4. المراجعات
يشمل الأجر {{revisions}}. والمراجعة هي تعديل على عمل مُسلَّم داخل النطاق المتفق عليه. أما العناصر الجديدة أو الصيغ الجديدة أو تغيير الاتجاه فهي عمل جديد يُسعَّر بشكل منفصل قبل بدئه.

5. التغييرات
يجوز لأي طرف طلب تغيير كتابةً. ويوضح المستقل أثره على السعر وتاريخ التسليم قبل تنفيذه، ولا يلزم أي طرف بالتغيير حتى يتفق الطرفان كتابةً، بما في ذلك بالبريد الإلكتروني.

6. التزامات العميل
يوفّر العميل المواد والوصول والموافقات التي يحتاجها العمل، ويرد على طلبات الملاحظات خلال خمسة أيام عمل. وتأخّر ذلك يؤخر تاريخ التسليم بعدد الأيام نفسه.

7. الملكية
عند استلام كامل المبلغ، يملك العميل المخرجات النهائية. ويحتفظ المستقل بملكية المسودات وملفات العمل والأفكار غير المستخدمة وأي أدوات أو قوالب استُخدمت في إنتاج العمل. ويجوز للمستقل عرض العمل في معرض أعماله ما لم يعترض العميل كتابةً.

8. السرية
يحفظ كل طرف معلومات الآخر غير العلنية ويستخدمها في هذا المشروع فقط. ويبقى هذا الالتزام سارياً بعد انتهاء الاتفاقية.

9. الإلغاء
يجوز لأي طرف إنهاء هذه الاتفاقية كتابةً. وإذا أنهى العميل الاتفاقية، يدفع مقابل كل عمل أُنجز حتى ذلك التاريخ إضافة إلى تعويض إلغاء بنسبة 25 بالمئة من الأجر المتبقي. وإذا أنهاها المستقل دون سبب، يعيد ما دُفع مقابل عمل لم يُسلَّم.

10. الضمان
يضمن المستقل أن العمل أصلي ولا ينتهك حقوق أحد عن علم، ويصحح أي خلل يُبلَّغ عنه خلال 14 يوماً من التسليم دون مقابل.

11. المسؤولية
لا يتحمل أي طرف المسؤولية عن الخسائر غير المباشرة أو التبعية. وتقتصر المسؤولية الإجمالية للمستقل بموجب هذه الاتفاقية على الأجر المستلم.

12. الاستقلالية
المستقل متعاقد مستقل وليس موظفاً، وهو مسؤول عن ضرائبه وتأمينه.

13. القانون
تخضع هذه الاتفاقية لقانون {{jurisdiction}}. ويسعى الطرفان أولاً إلى تسوية أي خلاف بالحوار وحسن النية.

14. كامل الاتفاق
هذا المستند هو الاتفاق الكامل بين الطرفين ويحل محل أي مناقشات سابقة. ولا يصح أي تعديل إلا كتابةً وباتفاق الطرفين.

{{notes}}

التوقيعات

المستقل: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'retainer-monthly',
    groupId: 'ongoing',
    titleEn: 'Monthly retainer agreement',
    titleAr: 'عقد شهري (ريتينر)',
    summaryEn: 'A monthly fee that reserves your time and sets how much work is included.',
    summaryAr: 'مبلغ شهري يحجز وقتك ويحدد كمية العمل المشمولة.',
    bodyEn: '''
MONTHLY RETAINER AGREEMENT

Between {{freelancer}} ("the Freelancer") and {{client}} ("the Client"), starting {{start}}.

1. What the retainer buys
The Client reserves the Freelancer's availability for {{project}}. Each month the retainer covers {{scope}}. Work beyond that is quoted separately at the Freelancer's current rate and approved in writing before it starts.

2. Monthly fee
The Client pays {{fee}} per month, invoiced on the first working day of each month and payable {{terms}}. {{deposit}}

3. Time and records
The Freelancer keeps a simple log of hours or tasks and sends it with the invoice. Unused time does not roll over to the next month and is not refunded, because the fee reserves availability rather than buying hours.

4. Response times
The Freelancer answers messages within one working day and attends scheduled calls. Emergency work outside agreed hours is billed at the agreed rate and confirmed in writing first.

5. Term and renewal
This agreement runs month to month from {{start}}. It renews automatically unless either party gives 14 days' written notice before the next billing date. {{deadline}}

6. Price changes
The Freelancer may change the monthly fee by giving 30 days' written notice. The change applies from the next renewal after that notice.

7. Pausing
If the Client pauses the retainer, availability is not held during the pause, and the Freelancer may take other work in that period.

8. Ownership
On receipt of payment for the month, the Client owns the deliverables produced in that month. The Freelancer keeps ownership of working files, systems and reusable components.

9. Confidentiality
Each party keeps the other's non-public information confidential and uses it only for this engagement.

10. Ending
Either party may end this agreement with 14 days' written notice. Fees for the current month remain payable. Either party may end it immediately for a serious breach that is not fixed within seven days of written notice.

11. Independent contractor
The Freelancer is an independent contractor and controls how the work is done.

12. Liability
The Freelancer's total liability in any month is limited to that month's fee. Neither party is liable for indirect loss.

13. Law
This agreement is governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Freelancer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية ريتينر شهري

بين {{freelancer}} ("المستقل") و{{client}} ("العميل")، تبدأ في {{start}}.

1. ماذا يشتري الريتينر
يحجز العميل توافر المستقل لمشروع {{project}}. ويغطي الريتينر شهرياً {{scope}}. وأي عمل يتجاوز ذلك يُسعَّر منفصلاً بسعر المستقل الحالي ويُعتمد كتابةً قبل بدئه.

2. المبلغ الشهري
يدفع العميل {{fee}} شهرياً، تُفوتر في أول يوم عمل من كل شهر وتُدفع {{terms}}. {{deposit}}

3. الوقت والسجلات
يحتفظ المستقل بسجل بسيط للساعات أو المهام ويرسله مع الفاتورة. والوقت غير المستخدم لا يُرحَّل إلى الشهر التالي ولا يُرد، لأن المبلغ يحجز التوافر ولا يشتري ساعات.

4. سرعة الاستجابة
يرد المستقل على الرسائل خلال يوم عمل واحد ويحضر المكالمات المجدولة. والعمل الطارئ خارج الساعات المتفق عليها يُفوتر بالسعر المتفق عليه ويُؤكَّد كتابةً أولاً.

5. المدة والتجديد
يسري هذا العقد شهرياً من {{start}}. ويتجدد تلقائياً ما لم يُشعر أحد الطرفين الآخر كتابةً قبل 14 يوماً من تاريخ الفوترة التالي. {{deadline}}

6. تغيير السعر
يجوز للمستقل تعديل المبلغ الشهري بإشعار كتابي مدته 30 يوماً. ويسري التعديل من التجديد التالي لذلك الإشعار.

7. التوقف المؤقت
إذا أوقف العميل الريتينر مؤقتاً، لا يُحجز التوافر خلال فترة التوقف، ويجوز للمستقل قبول أعمال أخرى في تلك الفترة.

8. الملكية
عند دفع الشهر، يملك العميل المخرجات المنتجة في ذلك الشهر. ويحتفظ المستقل بملكية ملفات العمل والأنظمة والمكوّنات القابلة لإعادة الاستخدام.

9. السرية
يحفظ كل طرف معلومات الآخر غير العلنية ويستخدمها في هذا التعاون فقط.

10. الإنهاء
يجوز لأي طرف إنهاء هذا العقد بإشعار كتابي مدته 14 يوماً. وتبقى رسوم الشهر الحالي مستحقة. ويجوز لأي طرف إنهاؤه فوراً في حال إخلال جسيم لا يُصلح خلال سبعة أيام من الإشعار الكتابي.

11. الاستقلالية
المستقل متعاقد مستقل ويحدد طريقة تنفيذ العمل.

12. المسؤولية
تقتصر مسؤولية المستقل الإجمالية في أي شهر على مبلغ ذلك الشهر. ولا يتحمل أي طرف الخسائر غير المباشرة.

13. القانون
يخضع هذا العقد لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المستقل: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'nda-mutual',
    groupId: 'special',
    titleEn: 'Mutual NDA',
    titleAr: 'اتفاقية سرية متبادلة',
    summaryEn:
        'Sign this before you hear the idea, see the data or share the files.',
    summaryAr: 'وقّعها قبل أن تسمع الفكرة أو ترى البيانات أو تشارك الملفات.',
    bodyEn: '''
MUTUAL NON-DISCLOSURE AGREEMENT

Between {{freelancer}} and {{client}}, effective {{start}}.

1. Purpose
The parties will discuss {{project}} (the "Purpose") and may share information that is not public.

2. Confidential information
Confidential information means anything shared for the Purpose that is marked confidential or would reasonably be understood as confidential: business plans, prices, customer data, designs, code, and unpublished work.

3. What is not confidential
Information that is already public, that the receiving party already had without a duty to keep it, that arrives from someone else without a duty, or that the receiving party develops independently without using the shared information.

4. Obligations
The receiving party will use the information only for the Purpose, protect it with reasonable care, and share it only with people who need it and are bound by similar duties.

5. Compelled disclosure
If a law or a court requires disclosure, the receiving party will tell the other party first where lawful, and disclose only what is required.

6. Term
This agreement lasts two years from {{start}}. Confidentiality continues for two years after it ends. {{deadline}}

7. Return or deletion
On written request, the receiving party will return or delete the confidential information and confirm in writing, except for copies kept by routine backup systems or required by law.

8. No licence
Nothing here grants a licence or any ownership of the information. No obligation to do business is created.

9. Remedies
The parties agree that a breach can cause harm that money cannot repair, so the harmed party may ask a court to stop it.

10. Law
This agreement is governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

{{freelancer}}: ______________________  Date: ____________

{{client}}: __________________________  Date: ____________
''',
    bodyAr: '''
اتفاقية سرية متبادلة

بين {{freelancer}} و{{client}}، سارية من {{start}}.

1. الغرض
يتناقش الطرفان حول {{project}} ("الغرض") وقد يتبادلان معلومات غير علنية.

2. المعلومات السرية
هي كل ما يُشارَك لأجل الغرض ويُصنَّف سرياً أو يُفهم عرفاً أنه سري: خطط العمل والأسعار وبيانات العملاء والتصاميم والشيفرة والأعمال غير المنشورة.

3. ما ليس سرياً
المعلومات العلنية أصلاً، أو التي كانت بحوزة الطرف المستلم دون التزام بالسرية، أو وصلته من طرف آخر دون التزام، أو طوّرها بنفسه دون استخدام المعلومات المتبادلة.

4. الالتزامات
يستخدم الطرف المستلم المعلومات في الغرض فقط، ويحميها بعناية معقولة، ولا يشاركها إلا مع من يحتاجها ويلتزم التزامات مماثلة.

5. الإفصاح الإجباري
إذا ألزمه قانون أو محكمة بالإفصاح، يُخبر الطرف الآخر أولاً حيث يجوز ذلك قانوناً، ويفصح عن القدر المطلوب فقط.

6. المدة
تسري هذه الاتفاقية سنتين من {{start}}. وتستمر السرية سنتين بعد انتهائها. {{deadline}}

7. الإعادة أو الحذف
بناءً على طلب كتابي، يعيد الطرف المستلم المعلومات السرية أو يحذفها ويؤكد ذلك كتابةً، باستثناء النسخ في أنظمة النسخ الاحتياطي الدورية أو ما يفرضه القانون.

8. لا ترخيص
لا يمنح هذا الاتفاق أي ترخيص أو ملكية للمعلومات، ولا يُنشئ التزاماً بالتعامل التجاري.

9. سبل الانتصاف
يتفق الطرفان على أن الإخلال قد يسبب ضرراً لا يُجبر بالمال، فيجوز للطرف المتضرر طلب وقفه من المحكمة.

10. القانون
تخضع هذه الاتفاقية لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

{{freelancer}}: ______________________  التاريخ: ____________

{{client}}: __________________________  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'hourly-consulting',
    groupId: 'ongoing',
    titleEn: 'Hourly consulting agreement',
    titleAr: 'عقد استشارات بالساعة',
    summaryEn:
        'Paid by the hour, with a minimum block and a cap you both agree to.',
    summaryAr: 'أجر بالساعة مع حد أدنى للجلسة وسقف يتفق عليه الطرفان.',
    bodyEn: '''
HOURLY CONSULTING AGREEMENT

Between {{freelancer}} ("the Consultant") and {{client}} ("the Client"), starting {{start}}.

1. Services
The Consultant provides {{scope}} for {{project}}. The Client may request work in writing and the Consultant will confirm the estimate before starting.

2. Rate and minimum
The rate is {{fee}}. Each piece of work is billed in a minimum block of one hour; work beyond that is billed in 15-minute units. {{deposit}}

3. Estimates
An estimate is a good-faith figure, not a cap. If the work looks like it will exceed an estimate by more than 20%, the Consultant stops and asks before continuing.

4. Monthly cap
Unless the Client approves more in writing, the Consultant will not bill more than {{revisions}} in one calendar month.

5. Time records
Invoices show the date, hours, a one-line description and the person who asked for the work.

6. Payment
Invoices are payable {{terms}}. The Consultant may suspend work on an invoice more than 14 days overdue.

7. Availability
Work is scheduled by agreement. The Consultant is not required to be available at short notice, and urgent work is billed at the agreed urgent rate if one is set.

8. Ownership
On payment, the Client owns the deliverables created for it. The Consultant keeps ownership of methods, know-how, templates and pre-existing tools.

9. Confidentiality
Each party keeps the other's non-public information confidential and uses it only for this engagement.

10. Ending
Either party may end this agreement with seven days' written notice. Work already done is payable.

11. Independent contractor
The Consultant is an independent contractor, not an employee.

12. Liability
The Consultant's total liability is limited to the fees paid in the three months before the claim. Neither party is liable for indirect loss.

13. Law
This agreement is governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Consultant: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية استشارات بالساعة

بين {{freelancer}} ("المستشار") و{{client}} ("العميل")، تبدأ في {{start}}.

1. الخدمات
يقدّم المستشار {{scope}} لمشروع {{project}}. ويطلب العميل العمل كتابةً ويؤكد المستشار التقدير قبل البدء.

2. السعر والحد الأدنى
السعر {{fee}}. ويُفوتر كل عمل بحد أدنى ساعة واحدة، وما زاد يُفوتر بوحدات 15 دقيقة. {{deposit}}

3. التقديرات
التقدير رقم مبني على حسن النية وليس سقفاً. وإذا ظهر أن العمل سيتجاوز التقدير بأكثر من 20 بالمئة، يتوقف المستشار ويستأذن قبل المتابعة.

4. السقف الشهري
ما لم يوافق العميل على أكثر كتابةً، لا تُفوتر أكثر من {{revisions}} في شهر ميلادي واحد.

5. سجلات الوقت
تُظهر الفاتورة التاريخ والساعات ووصفاً في سطر واسم من طلب العمل.

6. الدفع
تُدفع الفواتير {{terms}}. ويجوز للمستشار إيقاف العمل على فاتورة متأخرة أكثر من 14 يوماً.

7. التوافر
يُجدول العمل بالاتفاق. وليس على المستشار أن يكون متاحاً بإشعار قصير، والعمل العاجل يُفوتر بالسعر العاجل المتفق إن وُجد.

8. الملكية
عند الدفع، يملك العميل المخرجات المُنشأة له. ويحتفظ المستشار بملكية الأساليب والخبرة والقوالب والأدوات السابقة.

9. السرية
يحفظ كل طرف معلومات الآخر غير العلنية ويستخدمها في هذا التعاون فقط.

10. الإنهاء
يجوز لأي طرف إنهاء هذا العقد بإشعار كتابي مدته سبعة أيام. ويُدفع مقابل العمل المنجز.

11. الاستقلالية
المستشار متعاقد مستقل وليس موظفاً.

12. المسؤولية
تقتصر مسؤولية المستشار الإجمالية على الرسوم المدفوعة في الأشهر الثلاثة السابقة للمطالبة. ولا يتحمل أي طرف الخسائر غير المباشرة.

13. القانون
يخضع هذا العقد لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المستشار: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'design-services',
    groupId: 'project',
    titleEn: 'Design services agreement',
    titleAr: 'عقد خدمات تصميم',
    summaryEn: 'Design work with the rounds, the file handover and the usage rights spelled out.',
    summaryAr: 'عمل تصميم مع تحديد الجولات وتسليم الملفات وحقوق الاستخدام.',
    bodyEn: '''
DESIGN SERVICES AGREEMENT

Between {{freelancer}} ("the Designer") and {{client}} ("the Client"), starting {{start}}.

1. The design work
The Designer will create {{scope}} for "{{project}}". The agreed deliverable formats are listed here; source files are handed over only if this agreement says so.

2. Fee and payment
The fee is {{fee}}. {{deposit}} The balance is payable {{terms}}.

3. Rounds of revision
The fee includes {{revisions}}. Each round is one set of collected comments sent at once. Comments arriving in separate messages after a round is closed are a new round, billed at the Designer's hourly rate.

4. Approvals
One person on the Client side has final approval. The Designer is not responsible for disagreements inside the Client's team.

5. Ownership and licence
On full payment, the Client owns the final designs for the agreed use. The Designer keeps ownership of unused concepts and of any fonts, illustrations or components licensed from others, which the Client may use only under their licences.

6. Portfolio
The Designer may show the finished work in a portfolio and on social media unless the Client objects in writing before delivery.

7. Third-party costs
Stock images, fonts, printing and platform fees are not included in the fee unless stated, and are either paid directly by the Client or re-invoiced at cost.

8. Corrections
The Designer fixes errors in the delivered files at no charge for 14 days after delivery. Changes of mind are new work.

9. Confidentiality
Each party keeps the other's non-public information confidential.

10. Cancellation
If the Client cancels, work done to that date is payable plus a cancellation fee of 25% of the remaining fee.

11. Independent contractor
The Designer is an independent contractor.

12. Liability
The Designer's liability is limited to the fee received. Neither party is liable for indirect loss.

13. Law
Governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Designer: ______________________  {{freelancer}}  Date: ____________

Client: ________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية خدمات تصميم

بين {{freelancer}} ("المصمم") و{{client}} ("العميل")، تبدأ في {{start}}.

1. عمل التصميم
ينشئ المصمم {{scope}} لمشروع "{{project}}". وتُذكر هنا صيغ التسليم المتفق عليها، ولا تُسلَّم الملفات المصدرية إلا إذا نص هذا العقد على ذلك.

2. الأجر والدفع
الأجر {{fee}}. {{deposit}} ويُدفع الباقي {{terms}}.

3. جولات المراجعة
يشمل الأجر {{revisions}}. وكل جولة هي مجموعة ملاحظات واحدة تُرسل مرة واحدة. والملاحظات التي تصل في رسائل متفرقة بعد إغلاق الجولة تُعد جولة جديدة تُفوتر بسعر الساعة.

4. الموافقات
شخص واحد من جهة العميل يمنح الموافقة النهائية. ولا يتحمل المصمم مسؤولية الخلافات داخل فريق العميل.

5. الملكية والترخيص
عند الدفع الكامل، يملك العميل التصاميم النهائية للاستخدام المتفق عليه. ويحتفظ المصمم بملكية الأفكار غير المستخدمة وأي خطوط أو رسوم أو مكوّنات مرخّصة من آخرين، ولا يستخدمها العميل إلا وفق تراخيصها.

6. معرض الأعمال
يجوز للمصمم عرض العمل المنتهي في معرض أعماله وعلى شبكاته الاجتماعية ما لم يعترض العميل كتابةً قبل التسليم.

7. تكاليف الأطراف الثالثة
لا تشمل الصور الجاهزة والخطوط والطباعة ورسوم المنصات الأجرَ إلا إذا ذُكر ذلك، ويدفعها العميل مباشرة أو تُفوتر بسعر التكلفة.

8. التصحيحات
يصحح المصمم الأخطاء في الملفات المسلَّمة دون مقابل لمدة 14 يوماً بعد التسليم. أما تغيير الرأي فهو عمل جديد.

9. السرية
يحفظ كل طرف معلومات الآخر غير العلنية.

10. الإلغاء
إذا ألغى العميل، يُدفع مقابل العمل المنجز إضافة إلى تعويض إلغاء بنسبة 25 بالمئة من الأجر المتبقي.

11. الاستقلالية
المصمم متعاقد مستقل.

12. المسؤولية
تقتصر مسؤولية المصمم على الأجر المستلم. ولا يتحمل أي طرف الخسائر غير المباشرة.

13. القانون
يخضع لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المصمم: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'web-development',
    groupId: 'project',
    titleEn: 'Web development agreement',
    titleAr: 'عقد تطوير موقع',
    summaryEn: 'Milestones, staging, launch conditions and what happens after handover.',
    summaryAr: 'مراحل وتسليم وشرط إطلاق وما بعد التسليم.',
    bodyEn: '''
WEB DEVELOPMENT AGREEMENT

Between {{freelancer}} ("the Developer") and {{client}} ("the Client"), starting {{start}}.

1. The build
The Developer will build {{scope}} for "{{project}}" as described in the agreed brief. Features not in the brief are changes under clause 7.

2. Fee and milestones
The fee is {{fee}}, payable in stages: {{deposit}} Each stage is invoiced when that stage is delivered, and the next stage starts when it is paid.

3. Payment
Invoices are payable {{terms}}. Work may pause on overdue invoices.

4. What the Client provides
Content, images, brand files, hosting and domain access, and one person who can approve. Content arriving late moves the launch date.

5. Testing and acceptance
The Developer delivers to a staging address. The Client tests and reports defects within seven working days; after that the stage is accepted. A defect is a failure to match the brief, not a request for something new.

6. Launch
Launch happens when the final invoice is paid and the Client confirms in writing that staging is accepted. The Developer is not responsible for hosting outages, third-party services or the Client's own edits after launch.

7. Changes
New requests are quoted separately with their effect on price and date, and start only when approved in writing.

8. Ownership and licence
On full payment, the Client owns the custom code and content created for this project. The Developer keeps ownership of frameworks, libraries, internal tools and pre-existing code, and grants the Client a permanent licence to use them as part of this site. Third-party components stay under their own licences.

9. Support
Thirty days of bug fixing after launch is included. Ongoing maintenance is a separate agreement.

10. Confidentiality
Each party keeps the other's non-public information confidential, including access credentials, which are stored securely and revoked on request.

11. Ending
Either party may end this agreement in writing. Work done is payable; paid-for work products are handed over.

12. Liability
The Developer's liability is limited to the fee received. Neither party is liable for indirect loss, lost profit or data loss beyond reasonable backup practice.

13. Law
Governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Developer: ______________________  {{freelancer}}  Date: ____________

Client: ________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية تطوير موقع

بين {{freelancer}} ("المطوّر") و{{client}} ("العميل")، تبدأ في {{start}}.

1. التنفيذ
يبني المطوّر {{scope}} لمشروع "{{project}}" وفق الموجز المتفق عليه. وأي ميزة غير مذكورة في الموجز تُعد تغييراً وفق البند 7.

2. الأجر والمراحل
الأجر {{fee}} يُدفع على مراحل: {{deposit}} وتُفوتر كل مرحلة عند تسليمها، وتبدأ المرحلة التالية عند دفعها.

3. الدفع
تُدفع الفواتير {{terms}}. ويجوز إيقاف العمل على الفواتير المتأخرة.

4. ما يوفره العميل
المحتوى والصور وملفات الهوية والاستضافة والوصول إلى النطاق، وشخص واحد يملك الموافقة. وتأخر المحتوى يؤخر تاريخ الإطلاق.

5. الاختبار والقبول
يسلّم المطوّر إلى عنوان تجريبي. ويختبر العميل ويبلّغ عن الأخطاء خلال سبعة أيام عمل، وبعدها تُعد المرحلة مقبولة. والخطأ هو عدم مطابقة الموجز، وليس طلب شيء جديد.

6. الإطلاق
يتم الإطلاق عند دفع الفاتورة الأخيرة وتأكيد العميل كتابةً قبول النسخة التجريبية. ولا يتحمل المطوّر مسؤولية انقطاع الاستضافة أو خدمات الأطراف الثالثة أو تعديلات العميل بعد الإطلاق.

7. التغييرات
تُسعَّر الطلبات الجديدة منفصلاً مع بيان أثرها على السعر والتاريخ، ولا تبدأ إلا بعد موافقة كتابية.

8. الملكية والترخيص
عند الدفع الكامل، يملك العميل الشيفرة المخصصة والمحتوى المنشأ لهذا المشروع. ويحتفظ المطوّر بملكية الأطر والمكتبات والأدوات الداخلية والشيفرة السابقة، ويمنح العميل ترخيصاً دائماً لاستخدامها ضمن هذا الموقع. وتبقى مكوّنات الأطراف الثالثة تحت تراخيصها.

9. الدعم
يشمل العقد 30 يوماً من إصلاح الأخطاء بعد الإطلاق. والصيانة المستمرة اتفاق منفصل.

10. السرية
يحفظ كل طرف معلومات الآخر غير العلنية، بما في ذلك بيانات الوصول التي تُحفظ بأمان وتُلغى عند الطلب.

11. الإنهاء
يجوز لأي طرف إنهاء العقد كتابةً. ويُدفع مقابل العمل المنجز، وتُسلَّم مخرجات العمل المدفوعة.

12. المسؤولية
تقتصر مسؤولية المطوّر على الأجر المستلم. ولا يتحمل أي طرف الخسائر غير المباشرة أو الأرباح الفائتة أو فقدان البيانات بما يتجاوز ممارسات النسخ الاحتياطي المعقولة.

13. القانون
يخضع لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المطوّر: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'content-writing',
    groupId: 'project',
    titleEn: 'Writing and content agreement',
    titleAr: 'عقد كتابة ومحتوى',
    summaryEn: 'Articles, copy or scripts, with rounds, byline rules and publication terms.',
    summaryAr: 'مقالات أو نصوص مع جولات وشروط النشر وحق الاسم.',
    bodyEn: '''
WRITING SERVICES AGREEMENT

Between {{freelancer}} ("the Writer") and {{client}} ("the Client"), starting {{start}}.

1. The writing
The Writer will produce {{scope}} for "{{project}}". Word counts and formats are those in the brief; a piece more than 10% longer is priced pro rata.

2. Fee and payment
The fee is {{fee}}. {{deposit}} Payment is due {{terms}}.

3. Rounds
The fee includes {{revisions}}. A round is one set of comments in one message. Rewriting an approved piece for a new audience or a new angle is new work.

4. Research and sources
Interviews, paid databases and travel are not included unless stated. Facts the Writer cannot verify are flagged to the Client rather than invented.

5. Originality
The Writer warrants that the work is original, has not been published elsewhere, and is not generated by a tool in a way that infringes third-party rights. The Writer will name any tool used to draft or edit the work if the Client asks.

6. Ownership
On full payment, the Client owns the published work and may use it in any medium. The Writer keeps the right to show the work in a portfolio and, where the Client agrees, to republish it on their own site after 90 days.

7. Byline and credit
Where a byline is agreed, the Client will not remove or change it without asking. Ghostwritten work carries no byline.

8. Corrections
Factual errors reported within 14 days are corrected at no charge. Requests to change the argument, the tone or the structure are new work.

9. Confidentiality
Sources, unpublished plans and internal information stay confidential.

10. Cancellation
If the Client cancels a commissioned piece after the brief is approved, 50% of that piece's fee is payable; if the draft has been delivered, the full fee is payable.

11. Independent contractor
The Writer is an independent contractor.

12. Liability
The Writer's liability is limited to the fee received. The Client is responsible for legal review of claims in published material.

13. Law
Governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Writer: ______________________  {{freelancer}}  Date: ____________

Client: ______________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية خدمات كتابة

بين {{freelancer}} ("الكاتب") و{{client}} ("العميل")، تبدأ في {{start}}.

1. الكتابة
ينتج الكاتب {{scope}} لمشروع "{{project}}". وعدد الكلمات والصيغ كما في الموجز؛ وأي نص يتجاوز 10 بالمئة يُسعَّر بالتناسب.

2. الأجر والدفع
الأجر {{fee}}. {{deposit}} ويُدفع {{terms}}.

3. الجولات
يشمل الأجر {{revisions}}. والجولة مجموعة ملاحظات في رسالة واحدة. وإعادة كتابة نص معتمد لجمهور أو زاوية جديدة عمل جديد.

4. البحث والمصادر
لا تشمل المقابلات وقواعد البيانات المدفوعة والسفر إلا إذا ذُكرت. ويُنبَّه العميل إلى الحقائق التي لا يستطيع الكاتب التحقق منها بدل اختلاقها.

5. الأصالة
يضمن الكاتب أن العمل أصلي ولم يُنشر في مكان آخر ولا يُنشأ بأداة على نحو ينتهك حقوق الغير. ويسمّي الكاتب أي أداة استُخدمت في الكتابة أو التحرير إذا طلب العميل ذلك.

6. الملكية
عند الدفع الكامل، يملك العميل العمل المنشور ويجوز له استخدامه في أي وسيط. ويحتفظ الكاتب بحق عرض العمل في معرض أعماله، وبإعادة نشره على موقعه بعد 90 يوماً إذا وافق العميل.

7. الاسم والاعتماد
حيث يُتفق على ذكر اسم الكاتب، لا يحذفه العميل أو يغيّره دون سؤال. والعمل المكتوب باسم شخص آخر لا يحمل اسم الكاتب.

8. التصحيحات
تُصحح الأخطاء الواقعية المبلَّغ عنها خلال 14 يوماً دون مقابل. أما تغيير الحجة أو النبرة أو البنية فهو عمل جديد.

9. السرية
تبقى المصادر والخطط غير المنشورة والمعلومات الداخلية سرية.

10. الإلغاء
إذا ألغى العميل نصاً بعد اعتماد الموجز، يُدفع 50 بالمئة من أجره؛ وإذا سُلِّمت المسودة، يُدفع الأجر كاملاً.

11. الاستقلالية
الكاتب متعاقد مستقل.

12. المسؤولية
تقتصر مسؤولية الكاتب على الأجر المستلم. والعميل مسؤول عن المراجعة القانونية للادعاءات في المواد المنشورة.

13. القانون
يخضع لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

الكاتب: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ______________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'photo-video',
    groupId: 'project',
    titleEn: 'Photo and video agreement',
    titleAr: 'عقد تصوير فوتوغرافي وفيديو',
    summaryEn:
        'Shoot day, usage rights, credits and what happens to the raw files.',
    summaryAr: 'يوم التصوير وحقوق الاستخدام والاعتماد ومصير الملفات الأصلية.',
    bodyEn: '''
PHOTO AND VIDEO SERVICES AGREEMENT

Between {{freelancer}} ("the Producer") and {{client}} ("the Client"), starting {{start}}.

1. The shoot
The Producer will create {{scope}} for "{{project}}". Dates, locations and hours are those agreed in writing; extra hours on the day are billed at {{fee}} per hour and approved before the shoot continues.

2. Fee and payment
The fee is {{fee}}. {{deposit}} The balance is due {{terms}}.

3. Deliverables
The Producer delivers a set number of edited images or a finished cut, in the formats listed in the brief. Raw files and unused footage are not deliverables unless this agreement says so.

4. Revisions
The fee includes {{revisions}}. Changes to the edit after approval are billed hourly.

5. Usage licence
On payment, the Client may use the delivered work for the purposes agreed, for the period agreed, in the territories agreed. Use beyond that (advertising, resale, merchandise, another brand) needs a new licence.

6. Credit and portfolio
The Producer is credited where credits are normal, and may use the work in a portfolio and on social media unless the Client objects in writing. The Client will not alter the work in a way that misrepresents it.

7. People and permissions
Model releases, location permissions and permits are arranged by whichever party the brief says. The Client confirms it has consent from anyone appearing in the work it commissions.

8. Cancellation and weather
If the Client cancels with less than 48 hours' notice, 50% of the shoot fee is payable. If the Producer cancels, deposits are refunded and a new date is offered. Outdoor shoots affected by weather are rescheduled without penalty.

9. Ownership
The Producer owns the copyright in all images and footage. The Client receives the licence in clause 5.

10. Confidentiality
Unpublished client material stays confidential.

11. Liability
If the material is lost or damaged before delivery, the Producer's liability is limited to the fee received. The Client is responsible for insuring valuable items on set.

12. Independent contractor
The Producer is an independent contractor.

13. Law
Governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Producer: ______________________  {{freelancer}}  Date: ____________

Client: ________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية خدمات تصوير

بين {{freelancer}} ("المنتج") و{{client}} ("العميل")، تبدأ في {{start}}.

1. التصوير
ينتج المنتج {{scope}} لمشروع "{{project}}". والتواريخ والمواقع والساعات كما يُتفق كتابةً؛ والساعات الإضافية في يوم التصوير تُفوتر بـ{{fee}} للساعة وتُعتمد قبل استمرار التصوير.

2. الأجر والدفع
الأجر {{fee}}. {{deposit}} ويُدفع الباقي {{terms}}.

3. المخرجات
يسلّم المنتج عدداً محدداً من الصور المحررة أو نسخة نهائية، بالصيغ المذكورة في الموجز. ولا تُعد الملفات الأصلية والمشاهد غير المستخدمة مخرجات إلا إذا نص العقد على ذلك.

4. المراجعات
يشمل الأجر {{revisions}}. وتغييرات المونتاج بعد الاعتماد تُفوتر بالساعة.

5. ترخيص الاستخدام
عند الدفع، يجوز للعميل استخدام العمل المسلَّم للأغراض المتفق عليها وللمدة والأقاليم المتفق عليها. وأي استخدام يتجاوز ذلك (إعلانات، إعادة بيع، منتجات، علامة أخرى) يحتاج ترخيصاً جديداً.

6. الاعتماد والمعرض
يُذكر اسم المنتج حيث يكون الاعتماد معتاداً، ويجوز له عرض العمل في معرضه وعلى شبكاته الاجتماعية ما لم يعترض العميل كتابةً. ولا يعدّل العميل العمل بما يغير معناه.

7. الأشخاص والتصاريح
تُرتَّب موافقات الأشخاص وتصاريح المواقع والتصاريح الرسمية من الطرف الذي يحدده الموجز. ويؤكد العميل حصوله على موافقة كل من يظهر في العمل المطلوب.

8. الإلغاء والطقس
إذا ألغى العميل بإشعار أقل من 48 ساعة، يُدفع 50 بالمئة من أجر التصوير. وإذا ألغى المنتج، تُرد الدفعات ويُعرض موعد جديد. وتُعاد جدولة التصوير الخارجي المتأثر بالطقس دون غرامة.

9. الملكية
يملك المنتج حقوق النشر في كل الصور والمشاهد. ويحصل العميل على الترخيص في البند 5.

10. السرية
تبقى مواد العميل غير المنشورة سرية.

11. المسؤولية
إذا فُقدت المواد أو تلفت قبل التسليم، تقتصر مسؤولية المنتج على الأجر المستلم. والعميل مسؤول عن تأمين الأشياء الثمينة في موقع التصوير.

12. الاستقلالية
المنتج متعاقد مستقل.

13. القانون
يخضع لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المنتج: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'social-media',
    groupId: 'ongoing',
    titleEn: 'Social media management agreement',
    titleAr: 'عقد إدارة حسابات التواصل',
    summaryEn:
        'Monthly content, posting, response times and account ownership.',
    summaryAr: 'محتوى شهري ونشر وأوقات استجابة وملكية الحسابات.',
    bodyEn: '''
SOCIAL MEDIA MANAGEMENT AGREEMENT

Between {{freelancer}} ("the Manager") and {{client}} ("the Client"), starting {{start}}.

1. What is managed
The Manager will handle {{scope}} for "{{project}}": planning, creating, scheduling and reporting, in the accounts listed in the brief.

2. Monthly fee
The fee is {{fee}} per month, invoiced on the first working day and payable {{terms}}. {{deposit}}

3. Content volume
Each month includes the number of posts, stories and short videos stated in the brief. Extra content is quoted separately before it is made.

4. Approvals
The Client approves a monthly content calendar within three working days. Content not approved by the posting date is skipped and does not roll over. Same-day or emergency posts are billed at an agreed rush rate.

5. Accounts and access
The Client owns every account, page and domain. The Manager is given access as a user, not as the owner, and returns or revokes access on request.

6. Community management
The Manager replies to comments and messages during agreed hours, using the Client's voice and guidelines. Complaints, legal issues and press questions are escalated to the Client, not answered alone.

7. Advertising
Paid promotion is not included. If the Client wants ads, the Manager proposes a plan and a separate budget; ad spend is paid by the Client directly to the platform.

8. Reporting
A monthly report shows reach, engagement, follower change and what was published. Vanity metrics are reported honestly, without invented growth claims.

9. Ownership of content
On payment, the Client owns the content created for it. The Manager keeps ownership of templates, formats and tools, and may show results in a portfolio without revealing confidential figures.

10. Ending
Either party may end this agreement with 30 days' written notice. The current month remains payable.

11. Independent contractor
The Manager is an independent contractor and may work with other clients in other categories.

12. Liability
The Manager does not guarantee platform reach, follower counts or sales, and is not liable for platform policy changes, outages or account restrictions outside their control.

13. Law
Governed by the law of {{jurisdiction}}.

{{notes}}

SIGNED

Manager: ______________________  {{freelancer}}  Date: ____________

Client: ________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية إدارة حسابات التواصل

بين {{freelancer}} ("المدير") و{{client}} ("العميل")، تبدأ في {{start}}.

1. ما يُدار
يدير المدير {{scope}} لمشروع "{{project}}": التخطيط والإنشاء والجدولة والتقارير، في الحسابات المذكورة في الموجز.

2. المبلغ الشهري
الأجر {{fee}} شهرياً، تُفوتر في أول يوم عمل وتُدفع {{terms}}. {{deposit}}

3. كمية المحتوى
يشمل كل شهر عدد المنشورات والقصص والفيديوهات القصيرة المذكورة في الموجز. والمحتوى الإضافي يُسعَّر منفصلاً قبل إنشائه.

4. الموافقات
يعتمد العميل تقويم المحتوى الشهري خلال ثلاثة أيام عمل. والمحتوى غير المعتمد قبل تاريخ النشر يُلغى ولا يُرحَّل. والمنشورات العاجلة في اليوم نفسه تُفوتر بسعر الاستعجال المتفق.

5. الحسابات والوصول
يملك العميل كل حساب وصفحة ونطاق. ويُمنح المدير وصولاً كمستخدم لا كمالك، ويعيده أو يُلغيه عند الطلب.

6. إدارة التفاعل
يرد المدير على التعليقات والرسائل في الساعات المتفق عليها بصوت العميل وإرشاداته. والشكاوى والمسائل القانونية وأسئلة الصحافة تُرفع إلى العميل ولا تُجاب منفردة.

7. الإعلانات
الترويج المدفوع غير مشمول. وإذا أراد العميل إعلانات، يقترح المدير خطة وميزانية منفصلة، ويدفع العميل تكلفة الإعلان للمنصة مباشرة.

8. التقارير
يعرض التقرير الشهري الوصول والتفاعل وتغيّر المتابعين وما نُشر. وتُعرض المؤشرات بصدق دون ادعاءات نمو مخترعة.

9. ملكية المحتوى
عند الدفع، يملك العميل المحتوى المنشأ له. ويحتفظ المدير بملكية القوالب والصيغ والأدوات، ويجوز له عرض النتائج في معرض أعماله دون كشف أرقام سرية.

10. الإنهاء
يجوز لأي طرف إنهاء العقد بإشعار كتابي مدته 30 يوماً. ويبقى الشهر الحالي مستحقاً.

11. الاستقلالية
المدير متعاقد مستقل ويجوز له العمل مع عملاء آخرين في قطاعات أخرى.

12. المسؤولية
لا يضمن المدير وصولاً أو أعداد متابعين أو مبيعات، ولا يتحمل مسؤولية تغييرات سياسات المنصات أو انقطاعها أو تقييد الحسابات خارج سيطرته.

13. القانون
يخضع لقانون {{jurisdiction}}.

{{notes}}

التوقيعات

المدير: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'subcontractor',
    groupId: 'special',
    titleEn: 'Subcontractor agreement',
    titleAr: 'عقد متعاقد من الباطن',
    summaryEn: 'When you bring in help: who pays them, who owns their work, who is responsible.',
    summaryAr: 'حين تستعين بمساعدة: من يدفع ومن يملك ومن يتحمل المسؤولية.',
    bodyEn: '''
SUBCONTRACTOR AGREEMENT

Between {{freelancer}} ("the Contractor") and {{client}} ("the Subcontractor"), starting {{start}}.

1. The subcontracted work
The Subcontractor will deliver {{scope}} for "{{project}}". The Contractor gives the brief and the deadline; the Subcontractor decides how the work is done.

2. Fee
{{fee}}, payable {{terms}}, on receipt of an invoice that lists the work done. {{deposit}}

3. Relationship with the end client
The Subcontractor works for the Contractor, not for the end client, and communicates through the Contractor unless the Contractor agrees otherwise in writing. The Subcontractor will not approach the end client for work on this project or a related one for 12 months after it ends.

4. Confidentiality
The Subcontractor keeps the end client's identity, data and plans confidential, and signs any separate confidentiality document the end client requires.

5. Ownership and assignment
On payment, the Subcontractor assigns to the Contractor all rights in the work created for this project, and will sign any document needed to record that. The Subcontractor keeps the right to show the work in a portfolio unless confidentiality forbids it.

6. Standards and revisions
The work will be original, of professional quality and delivered on the agreed date. {{revisions}} Corrections of defects are free; new requests are quoted separately.

7. Tools and expenses
{{notes}} The Subcontractor provides their own tools unless agreed otherwise. Expenses need written approval before they are incurred.

8. Payment timing
The Contractor pays within seven days of receiving payment from the end client for that work, and no later than 30 days after the Subcontractor's invoice, whichever is later.

9. Ending
Either party may end this agreement with seven days' written notice. Work already delivered is payable.

10. Indemnity
The Subcontractor will cover the Contractor's losses caused by work that infringes third-party rights or breaches this agreement.

11. Independent contractor
The Subcontractor is an independent contractor, responsible for their own taxes, insurance and equipment.

12. Law
Governed by the law of {{jurisdiction}}.

SIGNED

Contractor: ____________________  {{freelancer}}  Date: ____________

Subcontractor: __________________  {{client}}  Date: ____________
''',
    bodyAr: '''
اتفاقية متعاقد من الباطن

بين {{freelancer}} ("المتعاقد") و{{client}} ("المتعاقد من الباطن")، تبدأ في {{start}}.

1. العمل المفوَّض
يقدّم المتعاقد من الباطن {{scope}} لمشروع "{{project}}". ويعطي المتعاقد الموجز والموعد النهائي، ويحدد المتعاقد من الباطن طريقة التنفيذ.

2. الأجر
{{fee}}، تُدفع {{terms}}، عند استلام فاتورة تذكر العمل المنجز. {{deposit}}

3. العلاقة مع العميل النهائي
يعمل المتعاقد من الباطن لصالح المتعاقد لا لصالح العميل النهائي، ويتواصل عبر المتعاقد ما لم يوافق المتعاقد كتابةً على غير ذلك. ولا يتواصل المتعاقد من الباطن مع العميل النهائي طلباً لعمل في هذا المشروع أو مشروع مرتبط لمدة 12 شهراً بعد انتهائه.

4. السرية
يحفظ المتعاقد من الباطن سرية هوية العميل النهائي وبياناته وخططه، ويوقّع أي مستند سرية منفصل يطلبه العميل النهائي.

5. الملكية والتنازل
عند الدفع، يتنازل المتعاقد من الباطن للمتعاقد عن كل الحقوق في العمل المنشأ لهذا المشروع، ويوقّع أي مستند لازم لتسجيل ذلك. ويحتفظ المتعاقد من الباطن بحق عرض العمل في معرض أعماله ما لم تمنع السرية ذلك.

6. المعايير والمراجعات
يكون العمل أصلياً وبجودة مهنية ومسلَّماً في التاريخ المتفق. {{revisions}} وتصحيح الأخطاء مجاني؛ والطلبات الجديدة تُسعَّر منفصلاً.

7. الأدوات والمصروفات
{{notes}} يوفر المتعاقد من الباطن أدواته ما لم يُتفق غير ذلك. والمصروفات تحتاج موافقة كتابية قبل إنفاقها.

8. توقيت الدفع
يدفع المتعاقد خلال سبعة أيام من استلام دفعة العميل النهائي عن ذلك العمل، وبما لا يتجاوز 30 يوماً من فاتورة المتعاقد من الباطن، أيهما لاحق.

9. الإنهاء
يجوز لأي طرف إنهاء العقد بإشعار كتابي مدته سبعة أيام. ويُدفع مقابل العمل المسلَّم.

10. التعويض
يغطي المتعاقد من الباطن خسائر المتعاقد الناتجة عن عمل ينتهك حقوق الغير أو يخالف هذه الاتفاقية.

11. الاستقلالية
المتعاقد من الباطن متعاقد مستقل مسؤول عن ضرائبه وتأمينه ومعداته.

12. القانون
يخضع لقانون {{jurisdiction}}.

التوقيعات

المتعاقد: ____________________  {{freelancer}}  التاريخ: ____________

المتعاقد من الباطن: ____________  {{client}}  التاريخ: ____________
''',
  ),
  ContractTemplate(
    id: 'change-order',
    groupId: 'special',
    titleEn: 'Scope change order',
    titleAr: 'أمر تغيير النطاق',
    summaryEn: 'The one-page document that stops free extra work, signed before you lift a finger.',
    summaryAr: 'صفحة واحدة توقف العمل الإضافي المجاني، تُوقَّع قبل أن تبدأ.',
    bodyEn: '''
CHANGE ORDER

Project: {{project}}
Client: {{client}}
Freelancer: {{freelancer}}
Date: {{start}}
Related agreement: the services agreement between the parties for this project.

1. What is changing
The original agreement covers the work as described there. This change order adds or changes the following:

{{scope}}

2. Why it is a change
This was not included in the original brief: it adds new deliverables, a new format, a new audience, or replaces work already approved.

3. Effect on price
Additional fee: {{fee}}, payable {{terms}}. {{deposit}}

4. Effect on delivery
The delivery date moves from the original date to {{deadline}}.

5. Effect on other terms
All other terms of the original agreement stay as they are, including ownership, confidentiality and cancellation.

6. Approval
This change order takes effect when both parties approve it in writing. Work on the change starts after that approval. Until then, the Freelancer continues with the original scope only.

{{notes}}

APPROVED

Freelancer: ______________________  {{freelancer}}  Date: ____________

Client: __________________________  {{client}}  Date: ____________
''',
    bodyAr: '''
أمر تغيير

المشروع: {{project}}
العميل: {{client}}
المستقل: {{freelancer}}
التاريخ: {{start}}
الاتفاقية المرتبطة: اتفاقية الخدمات بين الطرفين لهذا المشروع.

1. ما الذي يتغير
تغطي الاتفاقية الأصلية العمل كما هو موصوف فيها. ويضيف أمر التغيير هذا أو يعدّل ما يلي:

{{scope}}

2. لماذا يُعد تغييراً
لم يكن هذا مشمولاً في الموجز الأصلي: يضيف مخرجات جديدة أو صيغة جديدة أو جمهوراً جديداً، أو يستبدل عملاً معتمداً سابقاً.

3. أثره على السعر
أجر إضافي: {{fee}}، يُدفع {{terms}}. {{deposit}}

4. أثره على التسليم
يتحرك تاريخ التسليم من التاريخ الأصلي إلى {{deadline}}.

5. أثره على الشروط الأخرى
تبقى بقية شروط الاتفاقية الأصلية كما هي، بما فيها الملكية والسرية والإلغاء.

6. الموافقة
يسري أمر التغيير هذا عند موافقة الطرفين عليه كتابةً. ويبدأ العمل على التغيير بعد تلك الموافقة. وحتى ذلك الحين، يكمل المستقل النطاق الأصلي فقط.

{{notes}}

الموافقة

المستقل: ______________________  {{freelancer}}  التاريخ: ____________

العميل: ________________________  {{client}}  التاريخ: ____________
''',
  ),
];
