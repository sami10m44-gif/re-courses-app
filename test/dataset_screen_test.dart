import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:re_courses/models/course.dart';
import 'package:re_courses/providers/catalog_state.dart';
import 'package:re_courses/screens/dataset_screen.dart';
import 'package:re_courses/widgets/course_card.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
  });

  late SharedPreferences prefs;
  setUp(() async {
    prefs = await SharedPreferences.getInstance();
  });

  const sample = [
    Course(
      id: 'coursera-test-1',
      title: 'Python for Everybody',
      provider: 'University of Michigan',
      instructor: 'Charles Severance',
      level: 'مبتدئ',
      workload: 'غير متوفر',
      priceLabel: 'غير محدد',
      summary: 'وصف تجريبي',
      learns: ['Python'],
      highlights: ['التقييم 4.8 من 5'],
      url: 'https://www.coursera.org/learn/python',
    ),
  ];

  Widget wrap(Widget child, List<Override> overrides) {
    return ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs), ...overrides],
      child: MaterialApp(
        home: Directionality(textDirection: TextDirection.rtl, child: child),
      ),
    );
  }

  testWidgets('يعرض الدورات القادمة من الملف المضمّن', (tester) async {
    await tester.pumpWidget(
      wrap(
        const DatasetScreen(),
        [datasetCoursesProvider.overrideWith((ref) async => sample)],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(CourseCard), findsOneWidget);
    expect(find.text('Python for Everybody'), findsOneWidget);
  });

  testWidgets('فتح دورة من المجموعة يعرض التفاصيل ورابط Coursera', (tester) async {
    await tester.pumpWidget(
      wrap(
        const DatasetScreen(),
        [datasetCoursesProvider.overrideWith((ref) async => sample)],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Python for Everybody'));
    await tester.pumpAndSettle();

    expect(find.text('ما ستتعلم'), findsOneWidget);
    expect(find.text('فتح الدورة على Coursera'), findsOneWidget);
    expect(find.textContaining('HuggingFace'), findsOneWidget);
  });

  testWidgets('يعرض رسالة خطأ مع زر إعادة المحاولة عند فشل التحميل', (tester) async {
    await tester.pumpWidget(
      wrap(
        const DatasetScreen(),
        [datasetCoursesProvider.overrideWith((ref) async => throw Exception('boom'))],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('تعذّر تحميل دورات Coursera من الملف المضمّن.'), findsOneWidget);
    expect(find.text('إعادة المحاولة'), findsOneWidget);
  });
}
