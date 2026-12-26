import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:re_courses/providers/catalog_state.dart';
import 'package:re_courses/screens/catalog_screen.dart';
import 'package:re_courses/widgets/course_card.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
  });

  late SharedPreferences prefs;

  setUp(() async {
    prefs = await SharedPreferences.getInstance();
  });

  Widget app() {
    return ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: const MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: CatalogScreen(),
        ),
      ),
    );
  }

  testWidgets('يعرض الدورات الثمانية في القائمة', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.byType(CourseCard), findsNWidgets(8));
    expect(find.text('Introduction to Reverse Engineering with Ghidra'), findsOneWidget);
    expect(find.text('CNIT 126: Practical Malware Analysis'), findsOneWidget);
  });

  testWidgets('البحث يضيّق القائمة', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'CNIT 126');
    await tester.pumpAndSettle();

    expect(find.byType(CourseCard), findsOneWidget);
    expect(find.text('CNIT 126: Practical Malware Analysis'), findsOneWidget);
    expect(find.textContaining('Ghidra'), findsNothing);
  });

  testWidgets('فلتر مجاني يعرض الدورات المجانية فقط', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilterChip, 'مجاني'));
    await tester.pumpAndSettle();

    // 6 دورات متاحة مجانًا (بما فيها Cybrary بالوصول المحدود).
    expect(find.byType(CourseCard), findsNWidgets(6));
    expect(find.textContaining('Pluralsight'), findsNothing);
  });

  testWidgets('فلتر مدفوع يعرض الدورات المدفوعة فقط', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilterChip, 'مدفوع'));
    await tester.pumpAndSettle();

    expect(find.byType(CourseCard), findsNWidgets(2));
    expect(find.textContaining('Pluralsight'), findsOneWidget);
    expect(find.textContaining('Ghidra'), findsNothing);
  });

  testWidgets('فتح الدورة يظهر التفاصيل وما ستتعلم', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Introduction to Reverse Engineering with Ghidra'));
    await tester.pumpAndSettle();

    expect(find.text('ما ستتعلم'), findsOneWidget);
    expect(find.text('Hackaday'), findsOneWidget);
    expect(find.textContaining('Matthew Alt'), findsOneWidget);
  });

  testWidgets('إضافة الدورة إلى المرجعيات تُحدّث العدّاد', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.bookmark_border).first);
    await tester.pumpAndSettle();

    expect(find.text('1 مرجّع'), findsOneWidget);
    expect(find.byIcon(Icons.bookmark), findsOneWidget);
  });
}