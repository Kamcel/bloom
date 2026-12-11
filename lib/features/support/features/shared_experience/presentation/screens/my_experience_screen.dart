import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/controllers/experience_submission_controller.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/shared_experience_provider.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/experience_review_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/share_experience_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_error_view.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/submission_list.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/submission_loading_view.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The mother's own stories and where each one is in review. Private.
class MyExperiencesScreen extends ConsumerStatefulWidget {
  const MyExperiencesScreen({super.key});

  @override
  ConsumerState<MyExperiencesScreen> createState() =>
      _MyExperiencesScreenState();
}

class _MyExperiencesScreenState extends ConsumerState<MyExperiencesScreen> {
  Future<void> _confirmDelete(ExperienceSubmission submission) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this story?'),
        content: const Text('It will be removed from this device.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await ref
          .read(experienceSubmissionControllerProvider.notifier)
          .deleteSubmission(submission.id);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not delete that story.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final submissionsAsync = ref.watch(experienceSubmissionsProvider);

    // Keeps the auto-dispose controller alive while a delete is running.
    ref.watch(experienceSubmissionControllerProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'My stories',
        actions: [
          IconButton(
            tooltip: 'Write a story',
            onPressed: () => ShareExperienceScreen.open(context),
            icon: const Icon(Icons.add_rounded),
          ),
        ],
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppInsets.screenHorizontal,
          ),
          child: submissionsAsync.when(
            loading: () => const SubmissionsLoadingView(),
            error: (error, stackTrace) => ExperienceErrorView(
              message: 'We couldn’t load your stories.',
              onRetry: () => ref.invalidate(experienceSubmissionsProvider),
            ),
            data: (submissions) {
              if (submissions.isEmpty) {
                return const AppEmptyView(
                  title: 'No Stories Found',
                  message: 'Whenever you’re ready, you can share your experience at any time.',
                );
              }

              final newestFirst = [...submissions]
                ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

              return SubmissionList(
                submissions: newestFirst,
                onEdit: (s) => ShareExperienceScreen.open(context, existing: s),
                onReview: (s) => ExperienceReviewScreen.open(
                  context,
                  submission: s,
                  isExisting: true,
                ),
                onDelete: _confirmDelete,
              );
            },
          ),
        ),
      ),
    );
  }
}
