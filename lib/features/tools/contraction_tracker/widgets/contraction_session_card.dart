import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';

import 'package:flutter/material.dart';

/// One finished session in the history list.
class ContractionSessionCard extends StatelessWidget {
  const ContractionSessionCard({
    super.key,
    required this.session,
    required this.onTap,
    required this.onDelete,
  });

  final ContractionSession session;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final end = session.endedAt;

    return Material(
      color: context.colors.card,
      borderRadius: AppRadius.cardAll,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.standard),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formatSessionStart(session.startedAt),
                      style: context.text.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        contractionCountLabel(session.contractionCount),
                        if (end != null)
                          formatTrackedLength(
                            end.difference(session.startedAt),
                          ),
                      ].join(' · '),
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.tight),
                    Text(
                      'Avg ${formatStat(session.averageDuration)} long · every ${formatStat(session.averageInterval)}',
                      style: context.text.labelMedium,
                    ),
                  ],
                ),
              ),
              PopupMenuButton<_CardAction>(
                tooltip: 'More',
                onSelected: (_) => onDelete(),
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: _CardAction.delete,
                    child: Text('Delete'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _CardAction { delete }
