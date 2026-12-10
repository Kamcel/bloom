import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class JournalEmptyView extends StatelessWidget {
  const JournalEmptyView({
    super.key,
    required this.hasSearch,
    required this.onCreate,
  });

  /// True when a search or filter is active, so "empty" means "no matches".
  final bool hasSearch;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.breathing,
        horizontal: AppSpacing.group,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/state_images/bloom_empty.webp',
              fit: BoxFit.contain,
              height: 200,
              width: 400,
            ),
            // Icon(
            //   Icons.auto_stories_outlined,
            //   size: 48,
            //   color: context.colors.secondary,
            // ),
            const SizedBox(height: AppSpacing.standard),
            Text(
              hasSearch ? 'No matching entries' : 'Your journal starts here',
              style: context.text.titleLarge,
            ),
            const SizedBox(height: AppSpacing.tight),
            Text(
              hasSearch ? 'Try another search or change your filter.' : 'A quiet place for your thoughts, questions and reflections.',
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
            if (!hasSearch) ...[
              const SizedBox(height: AppSpacing.standard),
              FilledButton.icon(
                onPressed: onCreate,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Write your first entry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
