import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:re_courses/models/course.dart';
import 'package:re_courses/providers/catalog_state.dart';
import 'package:re_courses/screens/home_shell.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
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

  testWidgets('شريط التنقّل ينقل بين المسارات ودورات Coursera', (tester) async {
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPrefsProvider.overrideWithValue(prefs),
          datasetCoursesProvider.overrideWith((ref) async => sample),
        ],
        child: const MaterialApp(
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: HomeShell(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('مسارات الهندسة العكسية'), findsOneWidget);
    expect(find.text('Introduction to Reverse Engineering with Ghidra'), findsOneWidget);

    await tester.tap(find.text('دورات Coursera'));
    await tester.pumpAndSettle();

    expect(find.text('Python for Everybody'), findsOneWidget);
  });
}
