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
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyExperiencesScreen extends ConsumerStatefulWidget {
  const MyExperiencesScreen({super.key});

  @override
  ConsumerState<MyExperiencesScreen> createState() =>
      _MyExperiencesScreenState();
}

class _MyExperiencesScreenState extends ConsumerState<MyExperiencesScreen> {
  Future<void> _confirmDelete(ExperienceSubmission submission) async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.myStoriesDeleteTitle),
        content: Text(l10n.myStoriesDeleteMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.myStoriesCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.myStoriesDelete),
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
        SnackBar(
          content: Text(AppLocalizations.of(context)!.myStoriesDeleteError),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final submissionsAsync = ref.watch(experienceSubmissionsProvider);

    ref.watch(experienceSubmissionControllerProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.myStoriesTitle,
        actions: [
          IconButton(
            tooltip: l10n.myStoriesWrite,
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
              message: l10n.myStoriesLoadError,
              onRetry: () => ref.invalidate(experienceSubmissionsProvider),
            ),
            data: (submissions) {
              if (submissions.isEmpty) {
                return AppEmptyView(
                  title: l10n.myStoriesEmptyTitle,
                  message: l10n.myStoriesEmptyMessage,
                );
              }

              final newestFirst = [...submissions]
                ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

              return SubmissionList(
                submissions: newestFirst,
                onEdit: (submission) =>
                    ShareExperienceScreen.open(context, existing: submission),
                onReview: (submission) => ExperienceReviewScreen.open(
                  context,
                  submission: submission,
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
