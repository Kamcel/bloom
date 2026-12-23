import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/baby_movement.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/controllers/baby_movement_controller.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/provider/baby_movement_provider.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/utils/movement_format.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovementSessionDetailsScreen extends ConsumerWidget {
  final String sessionId;

  const MovementSessionDetailsScreen({super.key, required this.sessionId});

  void _showError(
    BuildContext context,
    Object error,
    StackTrace stackTrace, {
    required String operation,
    required String fallback,
  }) {
    BloomErrorMessage.log(error, stackTrace, context: operation);

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(BloomErrorMessage.from(error, fallback: fallback)),
      ),
    );
  }

  Future<void> _editMovement(
    BuildContext context,
    WidgetRef ref,
    BabyMovement movement,
  ) async {
    final current = movement.recordedAt;

    final date = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (date == null || !context.mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
    );

    if (time == null || !context.mounted) return;

    final updatedMovement = movement.copyWith(
      recordedAt: DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      ),
      updatedAt: DateTime.now(),
    );

    try {
      await ref
          .read(babyMovementControllerProvider.notifier)
          .updateMovement(updatedMovement);

      if (!context.mounted) return;

      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.movementUpdated)));
    } catch (error, stackTrace) {
      _showError(
        context,
        error,
        stackTrace,
        operation: 'Update baby movement',
        fallback: BloomErrorMessage.saveFailed,
      );
    }
  }

  Future<void> _deleteMovement(
    BuildContext context,
    WidgetRef ref,
    BabyMovement movement,
  ) async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.movementDeleteMovement),
        content: Text(l10n.movementDeleteConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.movementCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.movementDelete),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    try {
      final deleted = await ref
          .read(babyMovementControllerProvider.notifier)
          .deleteMovement(
            sessionId: movement.sessionId,
            movementId: movement.id,
          );

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(deleted ? l10n.movementDeleted : l10n.movementNotFound),
        ),
      );
    } catch (error, stackTrace) {
      _showError(
        context,
        error,
        stackTrace,
        operation: 'Delete baby movement',
        fallback: l10n.movementDeleteError,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();

    final sessionAsync = ref.watch(babyMovementSessionByIdProvider(sessionId));

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: CustomAppBar(
        title: l10n.movementSessionDetails,
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: sessionAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => AppErrorView(
            message: BloomErrorMessage.from(error),
            onRetry: () =>
                ref.invalidate(babyMovementSessionByIdProvider(sessionId)),
          ),
          data: (session) {
            if (session == null) {
              return Center(child: Text(l10n.movementSessionNotFound));
            }

            final duration = session.duration ?? Duration.zero;

            final movements = [...session.movements]
              ..sort((a, b) => a.recordedAt.compareTo(b.recordedAt));

            return ListView(
              padding: const EdgeInsets.all(AppInsets.screenHorizontal),
              children: [
                Text(
                  MovementFormat.fullDate(session.startedAt, locale),
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.min),
                Text(
                  '${MovementFormat.clock(session.startedAt)} - '
                  '${session.endedAt == null ? l10n.movementInProgress : MovementFormat.clock(session.endedAt!)}',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.group),
                Card(
                  child: Padding(
                    padding: AppInsets.card,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.movementSessionSummary,
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.standard),
                        _SummaryRow(
                          label: l10n.movementRecordedCount,
                          value: '${session.movementCount}',
                        ),
                        _SummaryRow(
                          label: l10n.movementDuration,
                          value: MovementFormat.duration(duration, l10n),
                        ),
                        _SummaryRow(
                          label: l10n.movementStarted,
                          value: MovementFormat.clock(session.startedAt),
                        ),
                        _SummaryRow(
                          label: l10n.movementEnded,
                          value: session.endedAt == null
                              ? l10n.movementNotEnded
                              : MovementFormat.clock(session.endedAt!),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.group),
                Text(
                  l10n.movementRecordedMovements,
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.min),
                if (movements.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.standard),
                    child: Text(l10n.movementNoMovements),
                  )
                else
                  ...movements.asMap().entries.map((entry) {
                    final index = entry.key;
                    final movement = entry.value;

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: colors.primaryContainer,
                        child: Text('${index + 1}'),
                      ),
                      title: Text(l10n.movementMovement(index + 1)),
                      subtitle: Text(
                        MovementFormat.date(movement.recordedAt, locale),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            MovementFormat.clock(movement.recordedAt),
                            style: textTheme.titleSmall,
                          ),
                          PopupMenuButton<String>(
                            onSelected: (action) {
                              if (action == 'edit') {
                                _editMovement(context, ref, movement);
                              } else if (action == 'delete') {
                                _deleteMovement(context, ref, movement);
                              }
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'edit',
                                child: Text(l10n.movementEditTime),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text(l10n.movementDeleteMovement),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                if (session.notes?.isNotEmpty == true) ...[
                  const SizedBox(height: AppSpacing.group),
                  Text(l10n.movementNotes, style: textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.min),
                  Card(
                    child: Padding(
                      padding: AppInsets.card,
                      child: Text(session.notes!),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.min),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: textTheme.bodyMedium),
          Text(
            value,
            style: textTheme.titleSmall?.copyWith(color: colors.onSurface),
          ),
        ],
      ),
    );
  }
}
