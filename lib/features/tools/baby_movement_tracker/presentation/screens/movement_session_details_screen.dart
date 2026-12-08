
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/provider/baby_movement_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovementSessionDetailsScreen extends ConsumerWidget {
  final String sessionId;

  const MovementSessionDetailsScreen({
    super.key,
    required this.sessionId,
  });

  String _clock(DateTime date) =>
      '${date.hour.toString().padLeft(2, '0')}:'
      '${date.minute.toString().padLeft(2, '0')}';

  String _date(DateTime date) =>
      '${date.day}/${date.month}/${date.year}';

  String _duration(Duration duration) =>
      '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final sessionAsync =
        ref.watch(babyMovementSessionByIdProvider(sessionId));

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Session Details'),
      ),
      body: SafeArea(
        child: sessionAsync.when(
          loading: () =>
              const Center(child: CircularProgressIndicator()),
          error: (error, _) =>
              Center(child: Text(error.toString())),
          data: (session) {
            if (session == null) {
              return const Center(
                child: Text('This session could not be found.'),
              );
            }

            final duration = session.duration ?? Duration.zero;
            final movements = [...session.movements]
              ..sort(
                (a, b) => a.recordedAt.compareTo(b.recordedAt),
              );

            return ListView(
              padding: const EdgeInsets.all(
                AppInsets.screenHorizontal,
              ),
              children: [
                Text(
                  _date(session.startedAt),
                  style: textTheme.titleLarge,
                ),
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
                        Text(
                          'Session Summary',
                          style: textTheme.titleMedium,
                        ),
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
                Text(
                  'Recorded Movements',
                  style: textTheme.titleMedium,
                ),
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
                      trailing: Text(
                        _clock(movement.recordedAt),
                        style: textTheme.titleSmall,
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

  const _SummaryRow({
    required this.label,
    required this.value,
  });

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
            style: textTheme.titleSmall?.copyWith(
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
