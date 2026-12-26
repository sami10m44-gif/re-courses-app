import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/courses.dart';
import '../data/dataset_courses.dart';
import '../models/course.dart';

final sharedPrefsProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Override sharedPrefsProvider in main()');
});

/// الدورات المنتقاة يدويًا (الثماني دورات من تقرير Class Central).
final coursesProvider = Provider<List<Course>>((ref) => kCourses);

/// الدورات الإضافية المحوّلة من مجموعة Coursera على HuggingFace.
final datasetCoursesProvider =
    FutureProvider<List<Course>>((ref) => loadDatasetCourses());

/// كل الدورات: المنتقاة ثم دورات المجموعة. تُستخدم للبحث عن دورة بمعرّفها.
final allCoursesProvider = Provider<List<Course>>((ref) {
  final dataset = ref.watch(datasetCoursesProvider).valueOrNull ?? const <Course>[];
  return <Course>[...kCourses, ...dataset];
});

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, Set<String>>(FavoritesNotifier.new);

class FavoritesNotifier extends Notifier<Set<String>> {
  static const _key = 'favorite_course_ids';

  @override
  Set<String> build() {
    final prefs = ref.watch(sharedPrefsProvider);
    return prefs.getStringList(_key)?.toSet() ?? <String>{};
  }

  bool isFavorite(String courseId) => state.contains(courseId);

  Future<void> toggle(String courseId) async {
    final next = {...state};
    if (next.contains(courseId)) {
      next.remove(courseId);
    } else {
      next.add(courseId);
    }
    state = next;
    await ref.read(sharedPrefsProvider).setStringList(_key, next.toList());
  }
}

final selectedCourseProvider =
    Provider.family<Course?, String>((ref, id) {
  for (final course in ref.watch(allCoursesProvider)) {
    if (course.id == id) return course;
  }
  return null;
});

/// فلاتر القائمة.
enum CourseFilter { all, free, paid, advanced }

extension CourseFilterX on CourseFilter {
  String get label => switch (this) {
        CourseFilter.all => 'الكل',
        CourseFilter.free => 'مجاني',
        CourseFilter.paid => 'مدفوع',
        CourseFilter.advanced => 'متقدم',
      };

  bool matches(Course course) => switch (this) {
        CourseFilter.all => true,
        CourseFilter.free => course.isFree,
        CourseFilter.paid => course.isPaid,
        CourseFilter.advanced => course.level == 'متقدم',
      };
}
