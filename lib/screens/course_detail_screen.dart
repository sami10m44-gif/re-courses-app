import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/catalog_state.dart';

class CourseDetailScreen extends ConsumerWidget {
  const CourseDetailScreen({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = ref.watch(selectedCourseProvider(courseId));
    final favorites = ref.watch(favoritesProvider);
    final isFavorite = favorites.contains(courseId);

    if (course == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('الدورة')),
        body: const Center(child: Text('الدورة غير متوفرة')),
      );
    }

    final url = course.url;
    final isCoursera = url != null && url.contains('coursera.org');

    return Scaffold(
      appBar: AppBar(
        title: Text(course.provider),
        actions: [
          IconButton(
            tooltip: isFavorite ? 'إزالة من المرجعيات' : 'أضف إلى المرجعيات',
            icon: Icon(isFavorite ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () => ref.read(favoritesProvider.notifier).toggle(courseId),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(course.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            'المدرّب: ${course.instructor}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _InfoChip(label: 'المستوى: ${course.level}'),
              _InfoChip(label: 'المدة: ${course.workload}'),
              _InfoChip(
                label: course.priceLabel,
                emphasized: course.isFree,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(course.summary, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 24),
          Text(
            'ما ستتعلم',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          for (final item in course.learns)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 20,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(item)),
                ],
              ),
            ),
          const SizedBox(height: 12),
          Text(
            'عن الدورة',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final highlight in course.highlights)
                Chip(label: Text(highlight)),
            ],
          ),
          if (url != null && url.isNotEmpty) ...[
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => launchUrl(Uri.parse(url)),
              icon: const Icon(Icons.open_in_new),
              label: const Text('فتح الدورة على Coursera'),
            ),
          ],
          const SizedBox(height: 24),
          Text(
            isCoursera
                ? 'المصدر: مجموعة بيانات Coursera على HuggingFace (رخصة Apache-2.0).'
                : 'المصدر: تقرير Class Central عن أكثر الدورات الشعبية عبر الإنترنت (إصدار 2027)، قسم الهندسة العكسية.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label, this.emphasized = false});

  final String label;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: emphasized
            ? theme.colorScheme.primaryContainer
            : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: emphasized
              ? theme.colorScheme.onPrimaryContainer
              : theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}