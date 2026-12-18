import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/submission_card.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class SubmissionList extends StatelessWidget {
  const SubmissionList({
    super.key,
    required this.submissions,
    required this.onEdit,
    required this.onReview,
    required this.onDelete,
  });

  final List<ExperienceSubmission> submissions;
  final ValueChanged<ExperienceSubmission> onEdit;
  final ValueChanged<ExperienceSubmission> onReview;
  final ValueChanged<ExperienceSubmission> onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ListView(
      padding: const EdgeInsets.only(
        top: AppSpacing.standard,
        bottom: AppSpacing.breathing,
      ),
      children: [
        Row(
          children: [
            Icon(
              Icons.lock_outline_rounded,
              size: 16,
              color: context.colors.textSecondary,
            ),
            const SizedBox(width: AppSpacing.tight),
            Expanded(
              child: Text(
                l10n.myStoriesPrivateNote,
                style: context.text.bodySmall,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.group),
        for (final submission in submissions)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.standard),
            child: SubmissionCard(
              submission: submission,
              onEdit: () => onEdit(submission),
              onReview: () => onReview(submission),
              onDelete: () => onDelete(submission),
            ),
          ),
      ],
    );
  }
}
