import 'package:flutter_test/flutter_test.dart';
import 'package:re_courses/models/course.dart';

void main() {
  test('Course.fromJson يقرأ الحقول ويحفظ الرابط', () {
    final course = Course.fromJson({
      'id': 'coursera-1',
      'title': 'Python for Everybody',
      'provider': 'University of Michigan',
      'instructor': 'Charles Severance',
      'level': 'مبتدئ',
      'workload': 'غير متوفر',
      'priceLabel': 'غير محدد',
      'summary': 'وصف',
      'learns': ['Python', 'Programming'],
      'highlights': ['التقييم 4.8 من 5'],
      'url': 'https://www.coursera.org/learn/python',
    });

    expect(course.title, 'Python for Everybody');
    expect(course.learns, ['Python', 'Programming']);
    expect(course.url, contains('coursera.org'));
    expect(course.isFree, isFalse);
    expect(course.isPaid, isFalse);
    expect(course.hasKnownPrice, isFalse);
  });

  test('Course.fromJson يعيد قيمًا افتراضية عند نقص الحقول', () {
    final course = Course.fromJson({
      'id': 'x',
      'title': '  t  ',
      'learns': 'not-a-list',
    });

    expect(course.id, 'x');
    expect(course.title, 't');
    expect(course.provider, 'غير متوفر');
    expect(course.level, 'غير محدد');
    expect(course.priceLabel, 'غير محدد');
    expect(course.learns, isEmpty);
    expect(course.highlights, isEmpty);
    expect(course.url, isNull);
  });

  test('تمييز المجاني والمدفوع وغير المحدد', () {
    Course make(String label) => Course(
          id: 'i',
          title: 't',
          provider: 'p',
          instructor: 'i',
          level: 'l',
          workload: 'w',
          priceLabel: label,
          summary: 's',
          learns: const [],
          highlights: const [],
        );

    expect(make('مجاني').isFree, isTrue);
    expect(make('مجاني بحدود (الشهادة مدفوعة)').isFree, isTrue);
    expect(make('مدفوع').isPaid, isTrue);
    expect(make('مدفوع مع تجربة مجانية').isPaid, isTrue);
    expect(make('غير محدد').hasKnownPrice, isFalse);
    expect(make('غير محدد').isFree, isFalse);
    expect(make('غير محدد').isPaid, isFalse);
  });
}
