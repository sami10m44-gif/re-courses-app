import 'package:flutter_test/flutter_test.dart';
import 'package:re_courses/data/dataset_courses.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('ملف دورات Coursera المضمّن يحوي 500 دورة صالحة', () async {
    final courses = await loadDatasetCourses();

    expect(courses, hasLength(500));
    expect(courses.map((course) => course.id).toSet(), hasLength(500));
    expect(
      courses.every((course) =>
          course.title.trim().isNotEmpty &&
          course.url != null &&
          course.url!.isNotEmpty),
      isTrue,
    );
    final first = courses.firstWhere((course) => course.id == 'coursera-5ec1a13989');
    expect(first.title, 'The Science of Well-Being');
    expect(first.isPaid, isFalse);
    expect(first.isFree, isFalse);
  });
}
