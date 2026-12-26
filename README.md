<div align="center">

# مسارات الهندسة العكسية

**معرض عربي لدورات هندسة البرمجيات العكسية — مبني بـ Flutter وRiverpod**

[![Flutter](https://img.shields.io/badge/Flutter-3.50.4-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.14-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Tests](https://img.shields.io/badge/tests-9%20passing-brightgreen)](test/)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)

<img src="docs/preview.png" alt="لقطة من شاشة التطبيق: قائمة الدورات" width="420">

</div>

## نظرة عامة

تطبيق Flutter يعرض ثماني دورات في هندسة البرمجيات العكسية، بواجهة عربية كاملة من
اليمين إلى اليسار. لكل دورة صفحة تفاصيل مستقلة، ويمكن البحث في القائمة وتصفيتها
وحفظ الدورات في «المرجعيات» محليًا.

المحتوى مأخوذ من تقرير Class Central: «أفضل 8 دورات في الهندسة العكسية لعام 2026:
من غيدرا إلى آي دي إيه برو» (إصدار 2027 من أكثر 250 دورة شعبية)، ولم تُضاف
أسعار أو روابط غير مذكورة فيه.

## الميزات

- **قائمة الدورات:** ثماني بطاقات تعرض العنوان والمزوّد والمدرّس والمستوى والمدة
  والسعر.
- **البحث:** في عنوان الدورة أو اسم المزوّد أو المدرّس.
- **الفلاتر:** الكل، مجاني، مدفوع، متقدم.
- **المرجعيات:** إضافة أي دورة أو إزالتها، مع حفظ محلي عبر
  `shared_preferences` يبقى بين التشغيلات.
- **صفحة التفاصيل:** المزوّد، المدرّس، المستوى، المدة، السعر، ملخص، قائمة «ما
  ستتعلم» ونقاط بارزة.
- **عربية RTL:** تخطيط من اليمين إلى اليسار، ونصوص عربية كاملة مع عناوين
  الدورات الإنجليزية كما وردت في المصدر.
- **Material 3** مع سمة مشتقة من لون واحد (`0xFF0F766E`).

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

**النتائج في هذا الإصدار:** 9 اختبارات ناجحة (6 اختبارات واجهة، 3 اختبارات
بيانات).

| الملف | ما يغطيه |
|---|---|
| `test/catalog_test.dart` | عرض الدورات الثمانية، البحث، الفلاتر (مجاني/مدفوع)، فتح صفحة التفاصيل، تحديث عدّاد المرجعيات |
| `test/course_data_test.dart` | تفرّد المعرّفات، اكتمال الحقول، اتساق تصنيف السعر |

`flutter analyze` بلا أخطاء أو تحذيرات؛ تبقى خمس ملاحظات معلومات عن اعتماد
`package:flutter/material.dart` في Flutter 3.50 (البديل المقترح `material_ui`
غير مطلوب في `pubspec.yaml`).

## البيانات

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

التصنيف في الفلاتر: الدورات المجانية هي الستّ التي يبدأ سعرها بـ «مجاني»
(بما فيها Cybrary بوصول محدود)، والمدفوعة هما Pluralsight وPentesterAcademy.

## توسيع الكتالوج من HuggingFace

أُضيف السكربت `tools/convert_hf_courses.py` لتحويل مجموعة
[azrai99/coursera-course-dataset](https://huggingface.co/datasets/azrai99/coursera-course-dataset)
(رخصة Apache-2.0، 6,645 دورة) إلى نفس مخطط `Course` المستخدم في التطبيق:

```bash
python3 tools/convert_hf_courses.py                  # أعلى 500 دورة تسجيلًا → assets/data/courses.json
python3 tools/convert_hf_courses.py --limit 0        # كل الدورات (6,645)
python3 tools/convert_hf_courses.py --min-rating 4.5 --min-reviews 100 --sort rating
python3 tools/convert_hf_courses.py --csv coursera_course_2024.csv --out assets/data/courses.json
```

- المصدر لا يحتوي عمود سعر، لذلك `priceLabel` = «غير محدد» بلا اختراع أسعار.
- الوصف والمهارات تبقى بالإنجليزية كما في المصدر؛ المستوى والمدة يحوّلان إلى العربية.
- الناتج `assets/data/courses.json` (500 دورة، نحو 550 كيلوبايت) جاهز للتحميل
  كـ asset، ولم يُربط بعد بشاشة الكتالوج.
- المصدر برخصة Apache-2.0 ويُذكر في `meta.source` داخل الملف الناتج.

## البنية المعمارية

تم إنشاء الحالة بـ Riverpod داخل `lib/providers/catalog_state.dart`:

- `coursesProvider`: `Provider<List<Course>>` يعيد القائمة الثابتة.
- `favoritesProvider`: `NotifierProvider<FavoritesNotifier, Set<String>>` يحفظ
  المعرّفات في `shared_preferences` تحت المفتاح `favorite_course_ids`.
- `selectedCourseProvider`: `Provider.family<Course?, String>` لاسترجاع دورة
  بواسطة المعرّف في صفحة التفاصيل.
- `CourseFilter`: تعداد للفلاتر مع امتداد `label` و`matches`.

```text
lib/
├── main.dart                       نقطة البدء وإعداد SharedPreferences
├── models/
│   └── course.dart                 نموذج الدورة
├── data/
│   └── courses.dart                بيانات الدورات الثمانية
├── providers/
│   └── catalog_state.dart          مزوّدات Riverpod والفلاتر
├── screens/
│   ├── catalog_screen.dart         القائمة والتعليم والفلترة
│   └── course_detail_screen.dart   صفحة التفاصيل
└── widgets/
    └── course_card.dart            بطاقة الدورة
test/
├── catalog_test.dart
└── course_data_test.dart
```

## ملاحظات وحدود

- القائمة ثابتة العدد (ثماني دورات) وتُعرض داخل `SingleChildScrollView`؛ عند
  توسّع الكتالوج يُفضَّل الانتقال إلى `ListView.builder`.
- لا توجد روابط خارجية للدورات لأن المقال المصدر لم يذكر عناوين URL.
- منصة أندرويد مولّدة في `android/`، لكن APK لم يُبنَ أو يُختبر لعدم توفر
  Android SDK على جهاز البناء.
- البحث والفلترة حالة محلية داخل الشاشة، وليسا محفوظين بين التشغيلات.

## خارطة الطريق

- إضافة روابط الدورات الرسمية بعد التحقق منها.
- الانتقال إلى قائمة كسولة عند زيادة عدد الدورات.
- اختبار بناء أندرويد وإضافة تكامل مستمر (GitHub Actions).
- إضافة لغة إنجليزية للواجهة.

## English Overview

**Reverse Engineering Paths** is a Flutter catalog of eight reverse-engineering
courses with an Arabic RTL interface. It offers search, filters (all / free /
paid / advanced), a detail page per course and locally persisted favorites.
State is managed with Riverpod and the UI uses Material 3.

- Run: `flutter pub get && flutter run -d chrome`
- Test: `flutter test` (9 passing)
- Build: `flutter build web`

Course data comes from Class Central's 2027 report on the most popular online
courses; descriptions, levels, workloads and prices were taken from the source
article, with no invented links or prices.

## الترخيص

هذا المشروع تحت رخصة MIT — انظر [LICENSE](LICENSE).
