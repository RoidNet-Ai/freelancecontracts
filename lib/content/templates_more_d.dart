import '../models.dart';

/// The release, the accessibility engagement and the account handover: the
/// three jobs freelancers take on that the standard project contract never
/// fits.
const List<ContractTemplate> templatesD = [

  ContractTemplate(
    id: 'model-release',
    groupId: 'special',
    titleEn: 'Model and property release',
    titleAr: 'إقرار إذن بالتصوير واستخدام الممتلكات',
    summaryEn: 'The signature that lets you and your client use a person\'s image, or a place, after the shoot.',
    summaryAr: 'التوقيع الذي يتيح لك ولعميلك استخدام صورة شخص أو مكان بعد التصوير.',
    bodyEn: '''
IMAGE AND PROPERTY RELEASE

This release is made on {{start}} between {{freelancer}} ("the Photographer") and {{client}} ("the Client"), and is signed by the person shown in the images or by someone with authority over the property.

1. What is released
The person signing below ("the Participant") took part in a shoot for the project "{{project}}" on {{start}}. The Participant releases the images, video and audio recorded that day in which they appear or their property appears.

2. What the images may be used for
The Client may use the material for its own marketing and editorial purposes, in print, online, in presentations and in paid advertising, in any country, for five years from the date above. The Client may crop, retouch and resize the material, but may not alter it in a way that changes its meaning.

3. What is not permitted
The material may not be sold as a stock image, licensed to a third party as a standalone product, used to suggest that the Participant endorses a product or service they have not agreed to, or used in a way that is defamatory, misleading or unlawful. Political, medical and adult uses need a separate written agreement.

4. Credit
Credit is given as "{{notes}}" where the format allows it. Credit is appreciated but is not a condition of this release.

5. Minors
If the Participant is under 18, a parent or guardian signs below and confirms they have authority to give this release.

6. Property
Where the images show a building, artwork or object, the person signing confirms they own it or are authorised by the owner to permit photography and the uses described above. Public streets and landmarks are not covered by this release and do not need one.

7. Payment
The Participant has received {{fee}} for their time and for this release. This is the full consideration; no further payment is due for the uses described in clause 2.

8. Withdrawal
The Participant may withdraw this release in writing for future uses. Withdrawal does not affect uses already made, printed material already produced, or archive copies kept for record.

9. Law
This release is governed by the law of {{jurisdiction}}.

Signed by the Participant or guardian:

Name:
Signature:
Date:

Signed for the Client:

Name:
Signature:
Date:
''',
    bodyAr: '''
إقرار إذن باستخدام الصور والممتلكات

يُعقد هذا الإقرار في {{start}} بين {{freelancer}} ("المصوّر") و{{client}} ("العميل")، ويوقّعه الشخص الظاهر في الصور أو من يملك صلاحية على الممتلكات.

1. ما يشمله الإقرار
شارك الموقّع أدناه ("المشارك") في جلسة تصوير لمشروع "{{project}}" بتاريخ {{start}}. ويأذن المشارك باستخدام الصور والفيديو والتسجيلات الصوتية المصوّرة ذلك اليوم والتي يظهر فيها أو تظهر فيها ممتلكاته.

2. أوجه الاستخدام المسموح
يجوز للعميل استخدام المواد لأغراض التسويق والمحتوى التحريري الخاصة به، مطبوعة وعلى الإنترنت وفي العروض وفي الإعلانات المدفوعة، في أي بلد، لمدة خمس سنوات من التاريخ أعلاه. ويجوز له القص والتعديل وتغيير المقاس، دون تغيير يمسّ المعنى.

3. ما لا يجوز
لا يجوز بيع المواد كصورة جاهزة، ولا ترخيصها لطرف ثالث كمنتج مستقل، ولا استخدامها للإيحاء بأن المشارك يوصي بمنتج أو خدمة لم يوافق عليها، ولا استخدامها بشكل تشهيري أو مضلل أو مخالف للقانون. والاستخدام السياسي أو الطبي أو للبالغين يحتاج اتفاقاً مكتوباً منفصلاً.

4. الإسناد
يُذكر الإسناد بالصيغة "{{notes}}" حيث يسمح المقاس. والإسناد مستحسن وليس شرطاً لهذا الإقرار.

5. القاصرون
إذا كان المشارك دون 18 عاماً، يوقّع أدناه أحد الوالدين أو الوصي ويقرّ بأنه يملك صلاحية منح هذا الإقرار.

6. الممتلكات
حين تُظهر الصور مبنى أو عملاً فنياً أو شيئاً، يقرّ الموقّع بأنه يملكه أو أنه مفوّض من المالك بالسماح بالتصوير وبالاستخدامات المذكورة أعلاه. والشوارع العامة والمعالم لا يشملها هذا الإقرار ولا تحتاج إليه.

7. المقابل
تلقّى المشارك {{fee}} مقابل وقته وهذا الإقرار، وهو المقابل الكامل، ولا يستحق أي مبلغ إضافي عن الاستخدامات المذكورة في البند 2.

8. السحب
يجوز للمشارك سحب الإقرار كتابةً بالنسبة للاستخدامات المستقبلية. ولا يؤثر السحب في استخدامات تمت، ولا في مطبوعات أُنتجت، ولا في النسخ المحفوظة للسجل.

9. القانون
يخضع هذا الإقرار لقانون {{jurisdiction}}.

توقيع المشارك أو الوصي:

الاسم:
التوقيع:
التاريخ:

توقيع عن العميل:

الاسم:
التوقيع:
التاريخ:
''',
  ),
  ContractTemplate(
    id: 'accessibility-audit',
    groupId: 'project',
    titleEn: 'Accessibility audit and remediation agreement',
    titleAr: 'اتفاق تدقيق الوصول وإصلاحه',
    summaryEn: 'An audit against a named standard, a list of what is in scope, and remediation as separate work.',
    summaryAr: 'تدقيق وفق معيار محدد، وقائمة بما يشمله النطاق، وإصلاح كعمل منفصل.',
    bodyEn: '''
ACCESSIBILITY AUDIT AND REMEDIATION AGREEMENT

This agreement is made on {{start}} between {{freelancer}} ("the Auditor") and {{client}} ("the Client").

1. Scope
The Auditor will test {{scope}} (the "Site") against WCAG 2.2 Level AA. The pages and templates in scope are listed in the schedule attached to this agreement. Pages added after {{start}}, third-party embeds, PDFs and native mobile apps are outside this scope unless the schedule names them.

2. Method
The audit uses automated checks on every page in scope, plus manual keyboard, focus-order, zoom to 200%, colour-contrast and screen-reader passes on a sample of templates the parties agree. The report states which pages were tested by hand and which by tool only, so the Client knows what the result covers.

3. Deliverables
The Auditor will deliver a written report listing each issue, the WCAG success criterion it fails, its severity, the page or component where it occurs, and the recommended fix. The report includes a prioritised list for the first two weeks of work. Deliverables are the report and one walkthrough call; fixing the Site is separate work.

4. Remediation
If the Client asks the Auditor to fix issues, the Auditor will quote the work against the report. Remediation is delivered as {{revisions}} of changes, each with a short note of what changed. Fixes the Client's own developers make are not reviewed unless a retest is agreed.

5. Retest
One retest of the pages in scope is included {{deadline}} after the fixes are deployed. A retest confirms the issues found are resolved; it is not a fresh audit and does not cover new content.

6. What is not promised
The Auditor tests against the named standard on the pages in scope and does not promise that the Site will pass any certification, that it is usable by every person, or that it meets the law of any country. Accessibility depends on content the Client adds later, on browsers and assistive technology that change, and on parts of the Site outside the scope.

7. Client responsibilities
The Client will provide test access, staging credentials, a contact who can answer questions about components, and the list of assistive technology its users actually use, where known. Delays in these move the delivery date by the same number of days.

8. Fee and payment
The Client will pay {{fee}} for the audit and the retest. Invoices are payable {{terms}}. Remediation is quoted and paid separately.

9. Confidentiality
Each party keeps the other's non-public information confidential, including the report, which describes weaknesses in the Client's Site. The Auditor may describe the engagement in general terms without naming the Client.

10. Liability
Each party is liable for its own acts. The Auditor's total liability under this agreement is limited to the fee paid for the audit, and neither party is liable for indirect or consequential loss.

11. Law
This agreement is governed by the law of {{jurisdiction}}.

Signed for the Auditor:

Name:
Signature:
Date:

Signed for the Client:

Name:
Signature:
Date:
''',
    bodyAr: '''
اتفاق تدقيق الوصول وإصلاحه

يُعقد هذا الاتفاق في {{start}} بين {{freelancer}} ("المدقّق") و{{client}} ("العميل").

1. النطاق
يختبر المدقّق {{scope}} ("الموقع") وفق معيار WCAG 2.2 المستوى AA. والصفحات والقوالب المشمولة مذكورة في الجدول المرفق. أما الصفحات المضافة بعد {{start}}، والمكوّنات المدمجة من أطراف ثالثة، وملفات PDF، والتطبيقات الأصلية للهاتف، فخارج هذا النطاق إلا إذا سمّاها الجدول.

2. المنهج
يشمل التدقيق فحوصاً آلية لكل صفحة مشمولة، إضافة إلى فحص يدوي بلوحة المفاتيح وترتيب التركيز والتكبير إلى 200% وتباين الألوان وقارئ الشاشة على عيّنة من القوالب يتفق عليها الطرفان. ويوضّح التقرير أي الصفحات فُحصت يدوياً وأيها بالأدوات فقط، ليعرف العميل ما تغطيه النتيجة.

3. المخرجات
يسلّم المدقّق تقريراً مكتوباً يسرد كل مشكلة، ومعيار النجاح الذي تخالفه، ودرجة خطورتها، والصفحة أو المكوّن الذي تظهر فيه، والإصلاح المقترح. ويتضمن التقرير قائمة أولويات لأسبوعين من العمل. والمخرجات هي التقرير ومكالمة عرض واحدة؛ أما إصلاح الموقع فعمل منفصل.

4. الإصلاح
إذا طلب العميل من المدقّق إصلاح المشكلات، يسعّر المدقّق العمل بناءً على التقرير. ويُسلّم الإصلاح على {{revisions}} من التغييرات، مع ملاحظة قصيرة لما تغيّر. ولا تُراجع إصلاحات مطوّري العميل إلا بإعادة اختبار متفق عليها.

5. إعادة الاختبار
تشمل الاتفاقية إعادة اختبار واحدة للصفحات المشمولة خلال {{deadline}} من نشر الإصلاحات. وتؤكد إعادة الاختبار حلّ المشكلات المكتشفة، وليست تدقيقاً جديداً ولا تشمل محتوى جديداً.

6. ما لا يُلتزم به
يختبر المدقّق وفق المعيار المسمى وعلى الصفحات المشمولة، ولا يضمن اجتياز الموقع أي شهادة، ولا أن يكون قابلاً للاستخدام من كل شخص، ولا مطابقته لقانون أي بلد. فالوصول يعتمد على محتوى يضيفه العميل لاحقاً، وعلى متصفحات وتقنيات مساعدة تتغير، وعلى أجزاء من الموقع خارج النطاق.

7. مسؤوليات العميل
يوفّر العميل وصولاً للاختبار وبيانات دخول بيئة الاختبار وجهة اتصال تجيب عن أسئلة المكوّنات، وقائمة التقنيات المساعدة التي يستخدمها مستخدموه فعلاً إن عُرفت. وتأخير هذه البنود يمدّد تاريخ التسليم بالأيام نفسها.

8. الأجر والدفع
يدفع العميل {{fee}} مقابل التدقيق وإعادة الاختبار، وتُدفع الفواتير {{terms}}. ويُسعّر الإصلاح ويُدفع منفصلاً.

9. السرية
يحفظ كل طرف معلومات الآخر غير العلنية، ومنها التقرير الذي يصف نقاط ضعف في موقع العميل. ويجوز للمدقّق وصف العمل بعبارات عامة دون ذكر اسم العميل.

10. المسؤولية
كل طرف مسؤول عن أفعاله. ومسؤولية المدقّق الإجمالية بموجب هذا الاتفاق محدودة بالأجر المدفوع للتدقيق، ولا يسأل أي طرف عن خسائر غير مباشرة أو تبعية.

11. القانون
يخضع هذا الاتفاق لقانون {{jurisdiction}}.

توقيع عن المدقّق:

الاسم:
التوقيع:
التاريخ:

توقيع عن العميل:

الاسم:
التوقيع:
التاريخ:
''',
  ),
  ContractTemplate(
    id: 'account-handover',
    groupId: 'special',
    titleEn: 'Domain, hosting and account handover',
    titleAr: 'تسليم النطاق والاستضافة والحسابات',
    summaryEn: 'Who owns the domain, the hosting and the ad accounts, and how access changes hands at the end.',
    summaryAr: 'من يملك النطاق والاستضافة وحسابات الإعلان، وكيف ينتقل الوصول في النهاية.',
    bodyEn: '''
ACCOUNT AND ACCESS HANDOVER AGREEMENT

This agreement is made on {{start}} between {{freelancer}} ("the Freelancer") and {{client}} ("the Client").

1. The accounts
The accounts covered are listed in the schedule: domain registrar, hosting, email, analytics, advertising, social profiles, app store listings and any payment or booking tool used for the project "{{project}}". Anything not in the schedule is not covered.

2. Ownership
Each account is owned by the Client. Where an account was opened in the Freelancer's name because the Client had none at the time, the Freelancer will transfer ownership to the Client within ten working days of a written request, and will confirm the transfer in writing.

3. Access during the work
The Freelancer is given delegated administrator access, not the only owner login. Multi-factor authentication stays with the Client's own phone or authenticator. Credentials are shared through a password manager link, never by email or chat.

4. What is transferred
At handover the Freelancer provides: a list of every account with its login address and the email that receives password resets; the domain registrar and the authorisation code if a registrar transfer is needed; the hosting plan and its renewal date; any paid licence in the Freelancer's name that the Client wants to keep, at the price the Client pays for it; and a note of the renewal dates and amounts due.

5. Timing and fees
Handover is completed by {{deadline}}. The Freelancer will keep the accounts working until then. Third-party fees the Freelancer paid for the Client's account are reimbursed at cost on {{terms}}. Work beyond the handover, such as migrating email or rebuilding a site on a new host, is quoted separately.

6. After handover
The Freelancer removes their own access within five working days of the Client confirming that everything works. The Freelancer keeps a record of what was transferred but no longer holds credentials. From that date the Client is responsible for renewals, backups, security and compliance.

7. If a renewal is missed
If the Client has not taken over an account by the handover date and a renewal falls due, the Freelancer may pay it and invoice the Client at cost, but is not obliged to. A domain that lapses can be bought by someone else; that risk passes to the Client at handover.

8. Data
Personal data in the accounts is the Client's. The Freelancer exports what the Client asks for before removing access, and deletes their own copies of that data within 30 days, except records kept for tax and accounting.

9. Warranty
The Freelancer warrants that the accounts are as described in the schedule and that no third party has a claim on them. The Freelancer does not warrant that a third-party provider will approve a transfer or keep a service running.

10. Law
This agreement is governed by the law of {{jurisdiction}}.

Signed for the Freelancer:

Name:
Signature:
Date:

Signed for the Client:

Name:
Signature:
Date:
''',
    bodyAr: '''
اتفاق تسليم الحسابات والوصول

يُعقد هذا الاتفاق في {{start}} بين {{freelancer}} ("المستقل") و{{client}} ("العميل").

1. الحسابات
الحسابات المشمولة مذكورة في الجدول: مسجّل النطاق، والاستضافة، والبريد، والتحليلات، والإعلانات، والحسابات الاجتماعية، وقوائم متاجر التطبيقات، وأي أداة دفع أو حجز تُستخدم لمشروع "{{project}}". وما ليس في الجدول غير مشمول.

2. الملكية
كل حساب مملوك للعميل. وإذا فُتح حساب باسم المستقل لأن العميل لم يكن لديه حساب حينها، ينقل المستقل الملكية إلى العميل خلال عشرة أيام عمل من طلب كتابي، ويؤكد النقل كتابةً.

3. الوصول أثناء العمل
يُمنح المستقل وصول مدير مفوّض، لا حساب المالك الوحيد. وتبقى المصادقة الثنائية على هاتف العميل أو تطبيقه. وتُشارك بيانات الدخول عبر رابط مدير كلمات مرور، لا بالبريد أو المحادثات.

4. ما يُسلَّم
عند التسليم يقدّم المستقل: قائمة بكل حساب وبريد الدخول والبريد الذي تصله رسائل إعادة تعيين كلمة المرور؛ ومسجّل النطاق ورمز الترخيص إن لزم نقل المسجّل؛ وخطة الاستضافة وتاريخ تجديدها؛ وأي ترخيص مدفوع باسم المستقل يريد العميل الاحتفاظ به بسعر يدفعه العميل؛ وملاحظة بتواريخ التجديد والمبالغ المستحقة.

5. التوقيت والأجور
يكتمل التسليم في {{deadline}}، ويُبقي المستقل الحسابات تعمل حتى ذلك الحين. وتُسدَّد رسوم الأطراف الثالثة التي دفعها المستقل عن حساب العميل بقيمتها {{terms}}. والعمل الإضافي، مثل نقل البريد أو إعادة بناء الموقع على استضافة جديدة، يُسعّر منفصلاً.

6. بعد التسليم
يزيل المستقل وصوله خلال خمسة أيام عمل من تأكيد العميل أن كل شيء يعمل. ويحفظ المستقل سجلاً بما سُلّم، ولا يحتفظ ببيانات دخول بعد ذلك. ومن ذلك التاريخ يكون العميل مسؤولاً عن التجديد والنسخ الاحتياطي والأمان والالتزام.

7. إذا فات تجديد
إذا لم يتولَّ العميل حساباً بحلول تاريخ التسليم وحان موعد تجديد، يجوز للمستقل دفعه وفتورته بقيمته، دون التزام بذلك. والنطاق الذي يسقط قد يشتريه غيره؛ وتنتقل هذه المخاطرة إلى العميل عند التسليم.

8. البيانات
البيانات الشخصية في الحسابات ملك للعميل. ويصدّر المستقل ما يطلبه العميل قبل إزالة وصوله، ويمحو نسخه من تلك البيانات خلال 30 يوماً، عدا السجلات المحفوظة للضرائب والمحاسبة.

9. الضمان
يقرّ المستقل بأن الحسابات كما هي موصوفة في الجدول، ولا يدّعي عليها طرف ثالث. ولا يضمن المستقل أن يوافق مزوّد خارجي على نقل، أو أن يبقي خدمة تعمل.

10. القانون
يخضع هذا الاتفاق لقانون {{jurisdiction}}.

توقيع عن المستقل:

الاسم:
التوقيع:
التاريخ:

توقيع عن العميل:

الاسم:
التوقيع:
التاريخ:
''',
  ),
];
