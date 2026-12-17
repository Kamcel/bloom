import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_session_tile.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CalmSessionList extends StatelessWidget {
  const CalmSessionList({
    super.key,
    required this.sessions,
    required this.practicesById,
    required this.onDelete,
  });

  final List<CalmSession> sessions;
  final Map<CalmPracticeId, CalmPractice> practicesById;
  final ValueChanged<CalmSession> onDelete;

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
                l10n.calmHistoryPrivate,
                style: context.text.bodySmall,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.group),
        for (final session in sessions)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.standard),
            child: CalmSessionTile(
              session: session,
              practice: practicesById[session.practiceId],
              onDelete: () => onDelete(session),
            ),
          ),
      ],
    );
  }
}
