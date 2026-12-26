<div align="center">

# مسارات الهندسة العكسية

**معرض عربي لدورات هندسة البرمجيات العكسية — مبني بـ Flutter وRiverpod**

[![Flutter](https://img.shields.io/badge/Flutter-3.50.4-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.14-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Tests](https://img.shields.io/badge/tests-17%20passing-brightgreen)](test/)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)

<img src="docs/preview.png" alt="لقطة من شاشة التطبيق: قائمة الدورات" width="420">

</div>

## نظرة عامة

تطبيق Flutter بواجهة عربية كاملة من اليمين إلى اليسار، فيه تبويبان في شريط تنقّل
سفلي:

1. **المسارات:** ثماني دورات منتقاة في هندسة البرمجيات العكسية من تقرير
   Class Central.
2. **دورات Coursera:** 500 دورة محوّلة من مجموعة
   [azrai99/coursera-course-dataset](https://huggingface.co/datasets/azrai99/coursera-course-dataset)
   على HuggingFace (رخصة Apache-2.0)، تُحمَّل من ملف JSON مضمّن في التطبيق.

لكل دورة صفحة تفاصيل مستقلة، وفي كلا التبويبين بحث وفلترة ومرجعيات محفوظة محليًا.

## الميزات

- **تبويبان:** «المسارات» للدورات الثماني المنتقاة، و«دورات Coursera» للدورات
  الخمسمئة المحوّلة من HuggingFace.
- **البطاقة:** العنوان والمزوّد والمدرّس والمستوى والمدة والسعر.
- **البحث:** في عنوان الدورة أو اسم المزوّد أو المدرّس، في أي تبويب.
- **الفلاتر:** الكل، مجاني، مدفوع، متقدم. دورات Coursera تظهر في «الكل» فقط لأن
  المصدر لا يذكر سعرها (`غير محدد`).
- **المرجعيات:** إضافة أي دورة أو إزالتها، مع حفظ محلي عبر `shared_preferences`
  يبقى بين التشغيلات ومشترك بين التبويبين.
- **صفحة التفاصيل:** المزوّد، المدرّس، المستوى، المدة، السعر، الملخص، «ما
  ستتعلم»، النقاط البارزة، وزر «فتح الدورة على Coursera» عندما تتوفر `url`.
- **عربية RTL:** تخطيط من اليمين إلى اليسار، ونصوص عربية كاملة مع عناوين
  الدورات ومحتواها كما وردت في المصادر.
- **Material 3** مع سمة مشتقة من لون واحد (`0xFF0F766E`).
- **قائمة كسولة:** عند تجاوز 40 نتيجة تُستخدم `ListView.builder`، وإلا فقائمة
  بسيطة (لتفادي بناء 500 بطاقة مرة واحدة).

## البدء السريع

### المتطلبات

- Flutter `3.50.4` (stable) مع Dart `3.14`
- منصة متاحة: Chrome للويب، أو Android SDK لبناء أندرويد

### التشغيل

```bash
flutter pub get
flutter run -d chrome        # الويب
flutter run -d <device-id>   # أو جهاز/محاكي متاح
```

### البناء

```bash
flutter build web            # الناتج في build/web
flutter build apk --release  # يحتاج Android SDK وJava
```

## الاختبارات والجودة

```bash
flutter test
flutter analyze
```

**النتائج في هذا الإصدار:** 17 اختبارًا ناجحًا.

| الملف | ما يغطيه |
|---|---|
| `test/catalog_test.dart` | الدورات الثمانية، البحث، الفلاتر (مجاني/مدفوع)، فتح التفاصيل، تحديث عدّاد المرجعيات |
| `test/course_data_test.dart` | تفرّد المعرّفات، اكتمال الحقول، تصنيف السعر (6 مجانية و2 مدفوعة) |
| `test/course_model_test.dart` | قراءة `Course.fromJson`، القيم الافتراضية، تمييز مجاني/مدفوع/غير محدد |
| `test/dataset_screen_test.dart` | عرض دورات المجموعة، فتح التفاصيل ورابط Coursera، حالة الخطأ وإعادة المحاولة |
| `test/dataset_asset_test.dart` | تحميل `assets/data/courses.json` الفعلي: 500 دورة صالحة ومعرّفات فريدة |
| `test/home_shell_test.dart` | التنقّل بين تبويبي «المسارات» و«دورات Coursera» |

`flutter analyze` بلا أخطاء أو تحذيرات؛ تبقى ملاحظات معلومات فقط عن اعتماد
`package:flutter/material.dart` في Flutter 3.50 (البديل المقترح `material_ui`
غير مطلوب في `pubspec.yaml`).

## البيانات

### دورات المسارات (منتقاة)

| # | الدورة | المزوّد | المدرّب | المستوى | المدة | السعر |
|---|---|---|---|---|---|---|
| 1 | Introduction to Reverse Engineering with Ghidra | Hackaday | Matthew Alt | مبتدئ | 4 إلى 5 ساعات | مجاني |
| 2 | Reverse Engineering 101 | Malware Unicorn | Amanda Rousseau | مبتدئ | 4 إلى 5 ساعات | مجاني |
| 3 | Reverse Engineering Intro to Windows | TryHackMe | فريق TryHackMe | مبتدئ | غير متوفر | مجاني |
| 4 | Reverse Engineering For Everyone! | Kevin Thomas | Kevin Thomas | مبتدئ | غير متوفر | مجاني |
| 5 | CNIT 126: Practical Malware Analysis | City College of San Francisco | Sam Bowne | مبتدئ | 16 أسبوعًا | مجاني |
| 6 | Intro to Malware Analysis and Reverse Engineering | Cybrary | Sean Pierce | متقدم | 9 ساعات | مجاني بحدود (الشهادة مدفوعة) |
| 7 | Security for Hackers and Developers: Reverse Engineering | Pluralsight | Dr. Jared DeMott | متوسط | 2 ساعة 4 دقائق | مدفوع مع تجربة مجانية |
| 8 | Reverse Engineering Linux 32-bit Applications | PentesterAcademy | Philip Polstra | مبتدئ | غير متوفر | مدفوع |

المحتوى مأخوذ من تقرير Class Central: «أفضل 8 دورات في الهندسة العكسية لعام 2026:
من غيدرا إلى آي دي إيه برو» (إصدار 2027 من أكثر 250 دورة شعبية). التصنيف في
الفلاتر: المجانية هي الستّ التي يبدأ سعرها بـ «مجاني» (بما فيها Cybrary بوصول
محدود)، والمدفوعة هما Pluralsight وPentesterAcademy.

### دورات Coursera (من HuggingFace)

500 دورة من `azrai99/coursera-course-dataset` (Apache-2.0)، محفوظة في
`assets/data/courses.json` ومحمّلة عبر `rootBundle`. لا يحتوي المصدر على عمود
سعر، لذلك `priceLabel` = «غير محدد»، ولا تُحسب هذه الدورات مجانية ولا مدفوعة.
الوصف والمهارات بالإنجليزية كما في المصدر، والمستوى والمدة محوّلان إلى العربية.

## تحويل مجموعة HuggingFace

السكربت `tools/convert_hf_courses.py` يعيد توليد الملف من المصدر (بايثون قياسي فقط):

```bash
python3 tools/convert_hf_courses.py                  # أعلى 500 دورة تسجيلًا → assets/data/courses.json
python3 tools/convert_hf_courses.py --limit 0        # كل الدورات (6,645)
python3 tools/convert_hf_courses.py --min-rating 4.5 --min-reviews 100 --sort rating
python3 tools/convert_hf_courses.py --csv coursera_course_2024.csv --out assets/data/courses.json
```

- ينزّل CSV من HuggingFace إلى `.cache/hf/` (مستثنى من Git) ويعيد المحاولة عند
  انقطاع الشبكة.
- يحوّل `Level` و`Schedule` إلى العربية، ويفكّ `Skills` ويوحّدها، ويبني النقاط
  البارزة من التقييم/المراجعات/المتدرّبين، ويرفض المكرر.
- يكتب `meta` فيه المصدر والرخصة وتاريخ التوليد وإحصاءات الصفوف.

## البنية المعمارية

تم إنشاء الحالة بـ Riverpod داخل `lib/providers/catalog_state.dart`:

- `coursesProvider`: `Provider<List<Course>>` يعيد الدورات الثماني المنتقاة.
- `datasetCoursesProvider`: `FutureProvider<List<Course>>` يقرأ
  `assets/data/courses.json` عبر `rootBundle`.
- `allCoursesProvider`: يدمج القائمتين ليبحث `selectedCourseProvider` عن أي دورة.
- `favoritesProvider`: `NotifierProvider<FavoritesNotifier, Set<String>>` يحفظ
  المعرّفات في `shared_preferences` تحت المفتاح `favorite_course_ids`.
- `selectedCourseProvider`: `Provider.family<Course?, String>` لصفحة التفاصيل.
- `CourseFilter`: تعداد للفلاتر مع امتداد `label` و`matches`.

```text
lib/
├── main.dart                       نقطة البدء وإعداد SharedPreferences
├── models/
│   └── course.dart                 نموذج الدورة + Course.fromJson
├── data/
│   ├── courses.dart                الدورات الثماني المنتقاة
│   └── dataset_courses.dart        تحميل دورات Coursera من الـ asset
├── providers/
│   └── catalog_state.dart          مزوّدات Riverpod والفلاتر
├── screens/
│   ├── home_shell.dart             شريط التنقّل بين التبويبين
│   ├── catalog_screen.dart         تبويب «المسارات»
│   ├── dataset_screen.dart         تبويب «دورات Coursera»
│   └── course_detail_screen.dart   صفحة التفاصيل ورابط Coursera
└── widgets/
    ├── course_list_view.dart       البحث والفلاتر والقائمة (مشترك)
    ├── course_card.dart            بطاقة الدورة
    └── favorites_count.dart        عدّاد المرجعيات في شريط العنوان
assets/data/courses.json            الدورات المحوّلة (500 دورة)
tools/convert_hf_courses.py         سكربت التحويل من HuggingFace
test/                               اختبارات البيانات والواجهة (17 اختبارًا)
```

## ملاحظات وحدود

- دورات Coursera لا تظهر في فلترَي «مجاني» و«مدفوع» لأن السعر غير مذكور في
  المصدر؛ تظهر في «الكل» و«متقدم» حسب مستواها.
- دورات المسارات الثماني بلا روابط خارجية لأن مقال Class Central لم يذكر عناوين
  URL؛ دورات Coursera تحمل رابطها الأصلي ويفتحه زر في صفحة التفاصيل عبر
  `url_launcher`.
- ملف `assets/data/courses.json` (نحو 550 كيلوبايت) يُقرأ كاملًا عند فتح تبويب
  «دورات Coursera»؛ لا توجد قاعدة بيانات محلية.
- منصة أندرويد مولّدة في `android/`، لكن APK لم يُبنَ أو يُختبر لعدم توفر
  Android SDK على جهاز البناء.
- البحث والفلترة حالة محلية داخل الشاشة، وليسا محفوظين بين التشغيلات.

## خارطة الطريق

- إضافة روابط الدورات الرسمية للمسارات الثماني بعد التحقق منها.
- اختبار بناء أندرويد وإضافة تكامل مستمر (GitHub Actions).
- إضافة لغة إنجليزية للواجهة.
- البحث في دورات Coursera من الخادم أو قاعدة بيانات عند تجاوز 500 دورة.

## English Overview

**Reverse Engineering Paths** is a Flutter catalog with an Arabic RTL interface.
It has two tabs: eight curated reverse-engineering courses from Class Central's
2027 report, and 500 Coursera courses converted from a HuggingFace dataset
(Apache-2.0) and bundled as a JSON asset. Both tabs offer search, filters and
locally persisted favorites; each course has a detail page, and Coursera courses
link out to their original URL. State is managed with Riverpod.

- Run: `flutter pub get && flutter run -d chrome`
- Test: `flutter test` (17 passing)
- Build: `flutter build web`

## الترخيص

هذا المشروع تحت رخصة MIT — انظر [LICENSE](LICENSE).
بيانات Coursera من `azrai99/coursera-course-dataset` تحت رخصة Apache-2.0.
