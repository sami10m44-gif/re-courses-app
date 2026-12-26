import 'package:flutter_test/flutter_test.dart';
import 'package:re_courses/data/courses.dart';

void main() {
  test('عدد الدورات ولاعباتها فريد', () {
    expect(kCourses, hasLength(8));
    final ids = kCourses.map((course) => course.id).toList();
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('كل دورة لها وصف وبرنامج تعلّم وعلامات', () {
    for (final course in kCourses) {
      expect(course.title.trim(), isNotEmpty, reason: course.id);
      expect(course.provider.trim(), isNotEmpty, reason: course.id);
      expect(course.summary.trim(), isNotEmpty, reason: course.id);
      expect(course.learns, isNotEmpty, reason: course.id);
      expect(course.highlights, isNotEmpty, reason: course.id);
    }
  });

  test('التصنيفات متسقة مع السعر', () {
    for (final course in kCourses) {
      expect(course.isFree || course.isPaid, isTrue, reason: course.id);
      expect(course.isFree, !course.isPaid, reason: course.id);
    }
  });
}