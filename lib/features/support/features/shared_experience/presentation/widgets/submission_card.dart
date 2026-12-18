import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_status.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/experience_presentation.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_category_pill.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/submission_status_chip.dart';
import 'package:bloom/features/support/features/shared_experience/utils/experience_formatters.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class SubmissionCard extends StatelessWidget {
  const SubmissionCard({
    super.key,
    required this.submission,
    required this.onEdit,
    required this.onReview,
    required this.onDelete,
  });

  final ExperienceSubmission submission;
  final VoidCallback onEdit;
  final VoidCallback onReview;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final status = submission.moderationStatus;
    final isDraft = status == ExperienceModerationStatus.draft;
    final canDelete = isDraft || status == ExperienceModerationStatus.rejected;
    final feedback = submission.moderationFeedback?.trim() ?? '';
    final syncNote = status == ExperienceModerationStatus.pending
        ? submission.syncStatus.localizedNote(context)
        : null;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SubmissionStatusChip(status: status),
              const Spacer(),
              Text(
                formatExperienceDate(submission.updatedAt),
                style: context.text.labelSmall,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.standard),
          Text(
            submission.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.titleMedium,
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            submission.story,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.tight),
          Row(
            children: [ExperienceCategoryPill(category: submission.category)],
          ),
          const SizedBox(height: AppSpacing.standard),
          Text(
            status.localizedDescription(context),
            style: context.text.bodySmall,
          ),
          if (syncNote != null) ...[
            const SizedBox(height: 4),
            Text(
              syncNote,
              style: context.text.labelSmall?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ],
          if (status == ExperienceModerationStatus.rejected &&
              feedback.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.standard),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.standard),
              decoration: BoxDecoration(
                color: context.colors.background,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.myStoriesTeamNote, style: context.text.labelMedium),
                  const SizedBox(height: 4),
                  Text(feedback, style: context.text.bodySmall),
                ],
              ),
            ),
          ],
          if (isDraft || canDelete) ...[
            const SizedBox(height: AppSpacing.standard),
            Row(
              children: [
                if (isDraft) ...[
                  TextButton(
                    onPressed: onEdit,
                    child: Text(l10n.myStoriesEdit),
                  ),
                  FilledButton.tonal(
                    onPressed: onReview,
                    child: Text(l10n.myStoriesReviewSubmit),
                  ),
                ],
                const Spacer(),
                if (canDelete)
                  IconButton(
                    tooltip: l10n.myStoriesDeleteTooltip,
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline_rounded),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
