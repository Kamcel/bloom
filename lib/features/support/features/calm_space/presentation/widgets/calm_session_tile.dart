import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_formatters.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_image.dart';
import 'package:flutter/material.dart';

class CalmSessionTile extends StatelessWidget {
  const CalmSessionTile({
    super.key,
    required this.session,
    required this.practice,
    required this.onDelete,
  });

  final CalmSession session;

  /// Null if the practice is no longer in the catalogue.
  final CalmPractice? practice;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        children: [
          CalmPracticeImage(practiceId: session.practiceId, size: 48, radius: 14),
          const SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(practice?.title ?? 'Calm practice', style: context.text.titleMedium),
                const SizedBox(height: 2),
                Text(
                  '${formatSessionDate(session.completedAt)} · ${formatSessionLength(session.actualDuration)}',
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton<_SessionAction>(
            tooltip: 'More',
            onSelected: (_) => onDelete(),
            itemBuilder: (_) => const [
              PopupMenuItem(value: _SessionAction.delete, child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}

enum _SessionAction { delete }
