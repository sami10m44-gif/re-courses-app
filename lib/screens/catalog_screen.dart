import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/catalog_state.dart';
import '../screens/course_detail_screen.dart';
import '../widgets/course_card.dart';

class CatalogScreen extends ConsumerStatefulWidget {
  const CatalogScreen({super.key});

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
  final _controller = TextEditingController();
  CourseFilter _filter = CourseFilter.all;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final courses = ref.watch(coursesProvider);
    final favorites = ref.watch(favoritesProvider);
    final theme = Theme.of(context);

    final results = courses.where((course) {
      final matchesFilter = _filter.matches(course);
      final query = _controller.text.trim();
      final matchesQuery = query.isEmpty ||
          course.title.toLowerCase().contains(query.toLowerCase()) ||
          course.provider.toLowerCase().contains(query.toLowerCase()) ||
          course.instructor.toLowerCase().contains(query.toLowerCase());
      return matchesFilter && matchesQuery;
    }).toList();

    final items = <Widget>[];
    for (var i = 0; i < results.length; i++) {
      items.add(
        CourseCard(
          course: results[i],
          isFavorite: favorites.contains(results[i].id),
          onToggleFavorite: () => ref
              .read(favoritesProvider.notifier)
              .toggle(results[i].id),
          onOpen: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => CourseDetailScreen(courseId: results[i].id),
            ),
          ),
        ),
      );
      if (i < results.length - 1) {
        items.add(const SizedBox(height: 12));
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('مسارات الهندسة العكسية'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Center(
              child: Text(
                '${favorites.length} مرجّع',
                style: theme.textTheme.labelLarge,
              ),
            ),
          ),
        ],
      ),
      body: Column(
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
                : SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    child: Column(children: items),
                  ),
          ),
        ],
      ),
    );
  }
}