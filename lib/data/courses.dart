import '../models/course.dart';

// بيانات مأخوذة من تقرير Class Central: "أكثر 250 دورة تدريبية شعبية عبر الإنترنت"
// (إصدار 2027)، قسم هندسة البرمجيات العكسية. لا تُضاف معلومات خارج المصدر.
const List<Course> kCourses = [
  Course(
    id: 'ghidra-hackaday',
    title: 'Introduction to Reverse Engineering with Ghidra',
    provider: 'Hackaday',
    instructor: 'Matthew Alt',
    level: 'مبتدئ',
    workload: '4 إلى 5 ساعات',
    priceLabel: 'مجاني',
    summary:
        'مقدمة عملية إلى Ghidra، أداة تفكيك مفتوحة المصدر، لفهم كيف يُبنى البرنامج '
        'وكيف تُقرأ تعليماته على معالج x86_64 في لينكس، ومنها تعديل سلوكه.',
    learns: [
      'كيف يُبنى البرنامج وُترجم من لغات عالية المستوى إلى كود آلة',
      'استخدام Ghidra لتفكيك البايت كود وإعادة بناء تعليمات x86 assembly',
      'ترجمة تراكيب C الشائعة (التحكم، الحلقات، المتغيرات، الدوال) إلى assembly',
      'مقارنة أدوات التحليل ومزاياها وعيوبها',
      'تعديل سلوك البرنامج المُترجم عبر الباتش',
      'مفاهيم نظام التشغيل مثل استدعاءات النظام',
    ],
    highlights: ['4–5 ساعات', '94 ألف مشاهدة', 'تمارين مع الحل', 'بدون شهادة'],
  ),
  Course(
    id: 'malware-unicorn-101',
    title: 'Reverse Engineering 101',
    provider: 'Malware Unicorn',
    instructor: 'Amanda Rousseau',
    level: 'مبتدئ',
    workload: '4 إلى 5 ساعات',
    priceLabel: 'مجاني',
    summary:
        'ورشة عملية مجانية لتحليل برمجيات خبيثة ويندوز: من إعداد بيئة تحليل آمنة '
        'إلى فحص عينة PE بطرق ثابتة وديناميكية.',
    learns: [
      'إعداد بيئة تحليل آمنة باستخدام VirtualBox',
      'مفاهيم نظام التشغيل وassembly، وتركيب برنامج PE النموذجي',
      'تفكيك كود مترجم من C وتتبّع مسار الهجوم',
      'استخدام أدوات فك التجميع والمبرمجون لتحليل ثابت وديناميكي',
      'كيف تختبئ البرمجيات الخبيثة وتتسلل وتخفي وظيفتها',
    ],
    highlights: ['4–5 ساعات', '8 جيجا رام', '40 جيجا تخزين', 'تمارين مخبرة'],
  ),
  Course(
    id: 'tryhackme-windows',
    title: 'Reverse Engineering Intro to Windows',
    provider: 'TryHackMe',
    instructor: 'فريق TryHackMe',
    level: 'مبتدئ',
    workload: 'غير متوفر',
    priceLabel: 'مجاني',
    summary:
        'مختبر عملي يقدّم أداة IDA داخل بيئة افتراضية لتحليل برمجيات ويندوز، '
        'من فك التجميع إلى التصحيح وفك تسمية دوال C++.',
    learns: [
      'إتقان وظائف IDA الأساسية: فك التجميع، فك التوقيع، والتصحيح',
      'تحليل الإطارات والدوائر في assembly وكيف تظهر الدوال',
      'استخدام push/pop لتعديل البرنامج وتتبّع الإطارات',
      'هياكل البيانات الشائعة: الستاك، المصفوفات، والكلاسات',
      'فك تسمية دوال C++ عند قراءة ملفات DLL',
    ],
    highlights: ['8 مهام على VM', '7.7 ألف تسجيل', '314 إعجاب', 'بدون شهادة'],
  ),
  Course(
    id: 'kevin-thomas-everyone',
    title: 'Reverse Engineering For Everyone!',
    provider: 'Kevin Thomas',
    instructor: 'Kevin Thomas',
    level: 'مبتدئ',
    workload: 'غير متوفر',
    priceLabel: 'مجاني',
    summary:
        'مرجع مجاني وشامل يغطي معماريات x86 وx64 وARM32 وARM64، من الأساسيات إلى '
        'التحليل والتصحيح وتعديل تعليمات ARM.',
    learns: [
      'معماريات المعالجات وإدارة الذاكرة والـ assembly',
      'قراءة برامج C وتفكيكها تعليمًا بتعليم',
      'هيكل الستاك والهيب وخط الأنابيب في المعالج',
      'عمل البوت سكتور في x64 وكيف يُستغل',
      'التصحيح وتعديل تعليمات ARM وإعادة بنائها',
    ],
    highlights: ['مجاني', 'مبتدئ', 'مستودع GitHub', 'Discord للمجتمع'],
  ),
  Course(
    id: 'cnit-126',
    title: 'CNIT 126: Practical Malware Analysis',
    provider: 'City College of San Francisco',
    instructor: 'Sam Bowne',
    level: 'مبتدئ',
    workload: '16 أسبوعًا',
    priceLabel: 'مجاني',
    summary:
        'دورة جامعية مجانية ذات 16 أسبوعًا في تحليل البرمجيات الخبيثة عمليًا، '
        'بكل موادها متاحة علنًا لدراسة ذات وتيرة.',
    learns: [
      'الفحص بالبرامج المضادة واستخراج النصوص من العينات',
      'التحليل الديناميكي في صندوق رمل (sandbox)',
      'تحليل ثابت متقدم مع IDA Pro',
      'تشخيص وظائف البرمجيات الخبيثة: التشغيل، التشفير، والشبكة',
      'تقنيات التغليف وفك التغليف، وتحيد المُحللات والأجهزة الافتراضية',
    ],
    highlights: ['16 أسبوعًا', 'ذات وتيرة', 'عينات حقيقية', 'IDA Pro وOllyDbg'],
  ),
  Course(
    id: 'cybrary-malware',
    title: 'Intro to Malware Analysis and Reverse Engineering',
    provider: 'Cybrary',
    instructor: 'Sean Pierce',
    level: 'متقدم',
    workload: '9 ساعات',
    priceLabel: 'مجاني بحدود (الشهادة مدفوعة)',
    summary:
        'مقدمة متقدمة لتحليل البرمجيات الخبيثة والهندسة العكسية، مع إعداد مختبر '
        'كامل وورش عملية لتحضير امتحان CEH.',
    learns: [
      'إعداد مختبر: ويندوز إكسبي، كالي، وتوجيه الحركة',
      'التحليل الديناميكي في الوقت الحقيقي وتقييم المخاطر',
      'التحليل الثابت وتصحيح أخطاء الكود وتفكيكه',
      'فهم التغليف، وتجاوز الحماية من الفك التجميعي والأجهزة الافتراضية',
      'استخدام Metasploit وكتابة Shellcode وأتمتة المهام',
    ],
    highlights: ['9 ساعات', 'متقدم', 'ورشة عملية', 'وصول محدود مجانيًا'],
  ),
  Course(
    id: 'pluralsight-re',
    title: 'Security for Hackers and Developers: Reverse Engineering',
    provider: 'Pluralsight',
    instructor: 'Dr. Jared DeMott',
    level: 'متوسط',
    workload: '2 ساعة 4 دقائق',
    priceLabel: 'مدفوع مع تجربة مجانية',
    summary:
        'دورة متخصصة في الهندسة العكسية باستخدام IDA Pro وBinary Ninja، مع '
        'تركيز على كود x86 وتعديل البرامج وكتابة سكربتات.',
    learns: [
      'إتقان IDA Pro وإيجاد كلمات مرور مخفية داخل التطبيقات',
      'اصطلاحات استدعاء x86 وقراءة الكود المترجم من C/C++',
      'مقارنة المستويات المعرفية للكود عالي المستوى مع assembly',
      'باتش البرمجيات وإصلاح الثغرات في الملفات المترجمة',
      'تخصيص IDA بالسكربتات لزيادة الإنتاجية',
    ],
    highlights: ['2 ساعة 4 دقائق', 'تقييم 4.2/5', 'تجربة مجانية', 'ورش عملية'],
  ),
  Course(
    id: 'pentesteracademy-linux32',
    title: 'Reverse Engineering Linux 32-bit Applications',
    provider: 'PentesterAcademy',
    instructor: 'Philip Polstra',
    level: 'مبتدئ',
    workload: 'غير متوفر',
    priceLabel: 'مدفوع',
    summary:
        'دورة مدفوعة في الهندسة العكسية لتطبيقات لينكس 32-بت، مع أدوات تصحيح '
        'وبرمجة نصية واستغلال نقاط ضعف شائعة.',
    learns: [
      'إعداد بيئة اختبار آمنة وأدوات التصحيح والفك',
      'لغة التجميع Intel واصطلاحات استدعاء لينكس',
      'تحديد واستغلال overflow، تجاوز الكومة، تنسيق السلسلة، وعيوب النواة',
      'أتمتة مهام الهندسة العكسية بلغة بايثون',
      'Shellcoding واستخدام Metasploit للاستغلال',
    ],
    highlights: ['مدفوع', 'مبتدئ', 'تطبيقات لينكس 32-بت', 'أدوات أتمتة'],
  ),
];