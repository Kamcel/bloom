import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/baby_movement.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/controllers/baby_movement_controller.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/provider/baby_movement_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovementSessionDetailsScreen extends ConsumerWidget {
  final String sessionId;

  const MovementSessionDetailsScreen({super.key, required this.sessionId});

  String _clock(DateTime date) =>
      '${date.hour.toString().padLeft(2, '0')}:'
      '${date.minute.toString().padLeft(2, '0')}';

  String _date(DateTime date) => '${date.day}/${date.month}/${date.year}';

  String _duration(Duration duration) =>
      '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';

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

      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Movement updated.')));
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
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete movement'),
        content: const Text(
          'This movement record will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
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
          content: Text(
            deleted ? 'Movement deleted.' : 'This movement could not be found.',
          ),
        ),
      );
    } catch (error, stackTrace) {
      _showError(
        context,
        error,
        stackTrace,
        operation: 'Delete baby movement',
        fallback: 'We couldn’t delete that movement. Please try again.',
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final sessionAsync = ref.watch(babyMovementSessionByIdProvider(sessionId));

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: CustomAppBar(
        title: 'Session Details',
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: sessionAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => AppErrorView(
            message: error.toString(),
            onRetry: () =>
                ref.invalidate(babyMovementSessionByIdProvider(sessionId)),
          ),
          data: (session) {
            if (session == null) {
              return const Center(
                child: Text('This session could not be found.'),
              );
            }

            final duration = session.duration ?? Duration.zero;

            final movements = [...session.movements]
              ..sort((a, b) => a.recordedAt.compareTo(b.recordedAt));

            return ListView(
              padding: const EdgeInsets.all(AppInsets.screenHorizontal),
              children: [
                Text(_date(session.startedAt), style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.min),
                Text(
                  '${_clock(session.startedAt)}'
                  ' - ${session.endedAt == null ? 'In progress' : _clock(session.endedAt!)}',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.group),
                Card(
                  child: Padding(
                    padding: AppInsets.card,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Session Summary', style: textTheme.titleMedium),
                        const SizedBox(height: AppSpacing.standard),
                        _SummaryRow(
                          label: 'Movements recorded',
                          value: '${session.movementCount}',
                        ),
                        _SummaryRow(
                          label: 'Duration',
                          value: _duration(duration),
                        ),
                        _SummaryRow(
                          label: 'Started',
                          value: _clock(session.startedAt),
                        ),
                        _SummaryRow(
                          label: 'Ended',
                          value: session.endedAt == null
                              ? 'Not ended'
                              : _clock(session.endedAt!),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.group),
                Text('Recorded Movements', style: textTheme.titleMedium),
                const SizedBox(height: AppSpacing.min),
                if (movements.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(AppSpacing.standard),
                    child: Text('No movements recorded.'),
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
                      title: Text('Movement ${index + 1}'),
                      subtitle: Text(_date(movement.recordedAt)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _clock(movement.recordedAt),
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
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit time'),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete movement'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                if (session.notes?.isNotEmpty == true) ...[
                  const SizedBox(height: AppSpacing.group),
                  Text('Notes', style: textTheme.titleMedium),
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
