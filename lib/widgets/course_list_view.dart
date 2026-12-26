import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/course.dart';
import '../providers/catalog_state.dart';
import '../screens/course_detail_screen.dart';
import 'course_card.dart';

/// واجهة قائمة الدورات مع البحث والفلاتر والمرجعيات. تُستخدم في شاشة
/// «المسارات» وفي شاشة «دورات Coursera» مع قائمة مختلفة لكل منهما.
class CourseListView extends ConsumerStatefulWidget {
  const CourseListView({super.key, required this.courses});

  final List<Course> courses;

  @override
  ConsumerState<CourseListView> createState() => _CourseListViewState();
}

class _CourseListViewState extends ConsumerState<CourseListView> {
  final _controller = TextEditingController();
  CourseFilter _filter = CourseFilter.all;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final favorites = ref.watch(favoritesProvider);
    final query = _controller.text.trim().toLowerCase();

    final results = widget.courses.where((course) {
      if (!_filter.matches(course)) return false;
      if (query.isEmpty) return true;
      return course.title.toLowerCase().contains(query) ||
          course.provider.toLowerCase().contains(query) ||
          course.instructor.toLowerCase().contains(query);
    }).toList();

    final items = <Widget>[];
    for (var i = 0; i < results.length; i++) {
      items.add(
        CourseCard(
          course: results[i],
          isFavorite: favorites.contains(results[i].id),
          onToggleFavorite: () =>
              ref.read(favoritesProvider.notifier).toggle(results[i].id),
          onOpen: () => _open(context, results[i]),
        ),
      );
      if (i < results.length - 1) {
        items.add(const SizedBox(height: 12));
      }
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: TextField(
            controller: _controller,
            textInputAction: TextInputAction.search,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'ابحث عن دورة أو مزوّد أو مدرّس',
              prefixIcon: const Icon(Icons.search),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              for (final filter in CourseFilter.values)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: FilterChip(
                    label: Text(filter.label),
                    selected: _filter == filter,
                    onSelected: (value) => setState(
                      () => _filter = value ? filter : CourseFilter.all,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: results.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('لا توجد دورات مطابقة لهذا البحث أو الفلتر.'),
                  ),
                )
              : results.length > 40
                  ? ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: results.length,
                      itemBuilder: (context, index) => Padding(
                        padding: EdgeInsets.only(
                          bottom: index == results.length - 1 ? 0 : 12,
                        ),
                        child: CourseCard(
                          course: results[index],
                          isFavorite: favorites.contains(results[index].id),
                          onToggleFavorite: () => ref
                              .read(favoritesProvider.notifier)
                              .toggle(results[index].id),
                          onOpen: () => _open(context, results[index]),
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      child: Column(children: items),
                    ),
        ),
      ],
    );
  }

  void _open(BuildContext context, Course course) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CourseDetailScreen(courseId: course.id),
      ),
    );
  }
}
