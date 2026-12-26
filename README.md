# مسارات الهندسة العكسية

تطبيق Flutter جديد لمعرض ثماني دورات في هندسة البرمجيات العكسية، مع صفحة تفاصيل
لكل دورة وفلترة وبحث ومرجعيات محفوظة محليًا. الواجهة عربية من اليمين إلى اليسار،
والإدارة تُدار بـ Riverpod.

![معاينة للتطبيق](docs/preview.png)

- بحث في الاسم أو المزوّد أو المدرّس
- فلاتر: الكل، مجاني، مدفوع، متقدم
- إضافة/إزالة من المرجعيات مع حفظ محلي
- صفحة تفاصيل لكل دورة: المزوّد، المدرّس، المستوى، المدة، السعر، وما ستتعلمه

## التشغيل

```bash
flutter pub get
flutter run -d chrome      # لوحة ويب
flutter run -d windows     # أو جهاز/منصة متاحة
```

## الاختبارات

```bash
flutter test
```

يشمل اختبار واجهة: عرض الثمانية، البحث، الفلتر المجاني، فتح صفحة التفاصيل،
وتحديث عدّاد المرجعيات؛ واختبار بيانات: تفرّد المعرّفات واكتمال الحقول.

## البناء

```bash
flutter build web      # ناتج ويب في build/web
flutter build apk --release   # يحتاج Android SDK وJava
```

## البيانات

ثمانية دورات مأخوذة من تقرير Class Central «أكثر 250 دورة تدريبية شعبية عبر
الإنترنت (إصدار 2027)»، قسم هندسة البرمجيات العكسية: Hackaday، Malware
Unicorn، TryHackMe، Kevin Thomas، CNIT 126، Cybrary، Pluralsight، و
PentesterAcademy. المعلومات (المزوّد، المدرّب، المستوى، المدة، الوصف، ما ستتعلمه)
مأخوذة من المقال، ولم تُضاف أسعار أو روابط غير مذكورة فيه.

## بنية المشروع

```
lib/
  main.dart                 نقطة البدء وإعداد SharedPreferences
  models/course.dart        نموذج الدورة
  data/courses.dart         بيانات الثمانية دورات
  providers/catalog_state.dart   Riverpod: القائمة، المرجعيات، الفلاتر
  screens/catalog_screen.dart    القائمة مع البحث والفلاتر
  screens/course_detail_screen.dart صفحة التفاصيل
  widgets/course_card.dart       بطاقة الدورة
test/                       اختبارات الواجهة والبيانات
```