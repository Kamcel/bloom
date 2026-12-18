import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';

import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_resume_card.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_safety_note.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_session_card.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_stat_card.dart';
import 'package:flutter/material.dart';

class ContractionHomeContent extends StatelessWidget {
  const ContractionHomeContent({
    super.key,
    required this.activeSession,
    required this.history,
    required this.isStarting,
    required this.onStart,
    required this.onContinue,
    required this.onOpenSession,
    required this.onDeleteSession,
    required this.onOpenHistory,
  });

  static const int _recentShown = 3;

  final ContractionSession? activeSession;
  final List<ContractionSession> history;
  final bool isStarting;
  final VoidCallback onStart;
  final VoidCallback onContinue;
  final ValueChanged<ContractionSession> onOpenSession;
  final ValueChanged<ContractionSession> onDeleteSession;
  final VoidCallback onOpenHistory;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;
    final active = activeSession;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppInsets.screenHorizontal,
        AppSpacing.standard,
        AppInsets.screenHorizontal,
        AppSpacing.breathing,
      ),
      children: [
        const ContractionSafetyNote(),
        const SizedBox(height: AppSpacing.group),
        if (active != null)
          ContractionResumeCard(session: active, onContinue: onContinue)
        else
          ContractionStartCard(onStart: onStart, isBusy: isStarting),
        const SizedBox(height: AppSpacing.group),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.contractionRecentSessions,
                style: context.text.titleLarge,
              ),
            ),
            if (history.length > _recentShown)
              TextButton(
                onPressed: onOpenHistory,
                child: Text(l10n.contractionViewAll),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.standard),
        if (history.isEmpty)
          Text(
            l10n.contractionNoSessionsMessage,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          )
        else
          for (final session in history.take(_recentShown))
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.standard),
              child: ContractionSessionCard(
                session: session,
                onTap: () => onOpenSession(session),
                onDelete: () => onDeleteSession(session),
              ),
            ),
      ],
    );
  }
}
