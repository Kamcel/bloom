import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_formatters.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_practice_presentation.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_image.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CalmSessionTile extends StatelessWidget {
  const CalmSessionTile({
    super.key,
    required this.session,
    required this.practice,
    required this.onDelete,
  });

  final CalmSession session;
  final CalmPractice? practice;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        children: [
          CalmPracticeImage(
            practiceId: session.practiceId,
            size: 48,
            radius: 14,
          ),
          const SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  practice?.id.localizedTitle(context) ??
                      l10n.calmPracticeFallback,
                  style: context.text.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  '${formatSessionDate(context, session.completedAt)} · '
                  '${formatSessionLength(context, session.actualDuration)}',
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton<_SessionAction>(
            tooltip: l10n.calmMenuMore,
            onSelected: (_) => onDelete(),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _SessionAction.delete,
                child: Text(l10n.calmDelete),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

enum _SessionAction { delete }
