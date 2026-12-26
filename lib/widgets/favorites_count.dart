import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/catalog_state.dart';

class FavoritesCount extends ConsumerWidget {
  const FavoritesCount({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(favoritesProvider).length;
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Center(
        child: Text(
          '$count مرجّع',
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
    );
  }
}
