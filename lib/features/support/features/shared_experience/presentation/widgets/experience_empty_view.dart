import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class ExperienceEmptyView extends StatelessWidget {
  const ExperienceEmptyView({
    super.key,
    required this.isFiltered,
    required this.onShowAll,
    required this.onShare,
  });

  /// True when a topic is selected, so "empty" means "nothing in this topic".
  final bool isFiltered;
  final VoidCallback onShowAll;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.group),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon(
            //   Icons.menu_book_outlined,
            //   size: 48,
            //   color: context.colors.secondary,
            // ),
            Image.asset(
              'assets/images/state_images/bloom_empty.webp',
              fit: BoxFit.cover,
              height: 300,
              width: 150,
            ),
            const SizedBox(height: AppSpacing.standard),
            Text(
              isFiltered
                  ? 'No stories in this topic yet'
                  : 'No shared experiences yet',
              textAlign: TextAlign.center,
              style: context.text.titleLarge,
            ),
            const SizedBox(height: AppSpacing.tight),
            Text(
              isFiltered ? 'Try another topic, or share your own.' : 'Stories from other women will appear here. You could be the first to share.',
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
            const SizedBox(height: AppSpacing.standard),
            if (isFiltered)
              OutlinedButton(
                onPressed: onShowAll,
                child: const Text('Show all stories'),
              ),
            const SizedBox(height: AppSpacing.standard),
            // FilledButton(
            //   onPressed: onShare,
            //   child: const Text('Share your story'),
            // ),
          ],
        ),
      ),
    );
  }
}
