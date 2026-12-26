import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/catalog_state.dart';
import '../widgets/course_list_view.dart';
import '../widgets/favorites_count.dart';

/// شاشة الدورات المنتقاة (الثماني دورات من تقرير Class Central).
class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursesProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('مسارات الهندسة العكسية'),
        actions: const [FavoritesCount()],
      ),
      body: CourseListView(courses: courses),
    );
  }
}
