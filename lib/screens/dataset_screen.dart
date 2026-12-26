import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/catalog_state.dart';
import '../widgets/course_list_view.dart';
import '../widgets/favorites_count.dart';

/// شاشة الدورات المحوّلة من مجموعة Coursera على HuggingFace.
class DatasetScreen extends ConsumerWidget {
  const DatasetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataset = ref.watch(datasetCoursesProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('دورات Coursera'),
        actions: const [FavoritesCount()],
      ),
      body: dataset.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'تعذّر تحميل دورات Coursera من الملف المضمّن.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => ref.invalidate(datasetCoursesProvider),
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          ),
        ),
        data: (courses) => CourseListView(courses: courses),
      ),
    );
  }
}
