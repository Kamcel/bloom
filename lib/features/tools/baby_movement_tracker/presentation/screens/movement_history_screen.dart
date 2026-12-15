import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/movement_session.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/provider/baby_movement_provider.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_day_chart.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_empty_state.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_metric_card.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/session_history_group.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MovementHistoryScreen extends ConsumerStatefulWidget {
  const MovementHistoryScreen({super.key});

  @override
  ConsumerState<MovementHistoryScreen> createState() =>
      _MovementHistoryScreenState();
}

class _MovementHistoryScreenState extends ConsumerState<MovementHistoryScreen> {
  static const int _chartDayCount = 7;

  bool _showChart = false;
  int _selectedIndex = _chartDayCount - 1;

  List<DateTime> get _chartDays {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return List.generate(
      _chartDayCount,
      (i) => today.subtract(Duration(days: _chartDayCount - 1 - i)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final historyAsync = ref.watch(babyMovementSessionHistoryProvider);

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: CustomAppBar(
        title: 'History',
        actions: [
          IconButton(
            onPressed: () => setState(() => _showChart = !_showChart),
            icon: Icon(
              _showChart ? Icons.list_rounded : Icons.bar_chart_rounded,
              color: colors.primary,
            ),
          ),
        ],
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: historyAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => AppErrorView(
            message: error.toString(),
            onRetry: () => ref.invalidate(babyMovementSessionHistoryProvider),
          ),
          data: (sessions) => _showChart
              ? _buildChart(context, sessions)
              : _buildList(context, sessions),
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context, List<MovementSession> sessions) {
    if (sessions.isEmpty) {
      return const MovementEmptyState(message: 'No sessions yet');
    }

    final groups = <DateTime, List<MovementSession>>{};

    for (final session in sessions) {
      groups.putIfAbsent(_dateOnly(session.startedAt), () => []).add(session);
    }

    final days = groups.keys.toList()..sort((a, b) => b.compareTo(a));

    return ListView.separated(
      padding: const EdgeInsets.all(AppInsets.screenHorizontal),
      itemCount: days.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppSpacing.min),
      itemBuilder: (context, index) {
        final day = days[index];
        final daySessions = [...groups[day]!]
          ..sort((a, b) => a.startedAt.compareTo(b.startedAt));

        return SessionHistoryGroup(
          dateLabel: _dayLabel(day),
          rows: [for (final session in daySessions) _rowFor(session)],
          onRowTap: (rowIndex) {
            final session = daySessions[rowIndex];

            context.push(
              Routes.movementSessionDetailsScreen.replaceFirst(
                ':sessionId',
                session.id,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildChart(BuildContext context, List<MovementSession> sessions) {
    final textTheme = Theme.of(context).textTheme;
    final days = _chartDays;
    final selectedDay = days[_selectedIndex];

    int minutesOn(DateTime day) => sessions
        .where((session) => _sameDay(session.startedAt, day))
        .fold(0, (sum, session) => sum + (session.duration?.inMinutes ?? 0));

    final daySessions =
        sessions
            .where((session) => _sameDay(session.startedAt, selectedDay))
            .toList()
          ..sort((a, b) => a.startedAt.compareTo(b.startedAt));

    final total = minutesOn(selectedDay);
    final average = daySessions.isEmpty ? 0 : total ~/ daySessions.length;

    final chartDays = [
      for (final day in days)
        MovementChartDay(
          weekday: _monthAbbr(day),
          dayNumber: '${day.day}',
          totalMinutes: minutesOn(day),
        ),
    ];

    return ListView(
      padding: const EdgeInsets.all(AppInsets.screenHorizontal),
      children: [
        MovementDayChart(
          days: chartDays,
          selectedIndex: _selectedIndex,
          onDaySelected: (index) {
            setState(() => _selectedIndex = index);
          },
        ),
        const SizedBox(height: AppSpacing.min),
        Row(
          children: [
            Expanded(
              child: MovementMetricCard(
                icon: Icons.repeat,
                iconColor: AppColor.deepLavender,
                iconBackground: AppColor.softLavender.withValues(alpha: 0.4),
                value: '${daySessions.length}',
                unit: 'times',
                label: 'Sessions',
              ),
            ),
            const SizedBox(width: AppSpacing.tight),
            Expanded(
              child: MovementMetricCard(
                icon: Icons.access_time,
                iconColor: AppColor.deepLavender,
                iconBackground: AppColor.softLavender.withValues(alpha: 0.4),
                value: '$total',
                unit: 'min',
                label: 'Total Time',
              ),
            ),
            const SizedBox(width: AppSpacing.tight),
            Expanded(
              child: MovementMetricCard(
                icon: Icons.timer_outlined,
                iconColor: AppColor.softSage,
                iconBackground: AppColor.sageTint,
                value: '$average',
                unit: 'min',
                label: 'Avg. Time',
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.group),
        Text(_fullDayLabel(selectedDay), style: textTheme.titleMedium),
        const SizedBox(height: AppSpacing.min),
        if (daySessions.isEmpty)
          const SizedBox(height: 240, child: MovementEmptyState())
        else
          SessionHistoryGroup(
            dateLabel: _dayLabel(selectedDay),
            rows: [for (final session in daySessions) _rowFor(session)],
            onRowTap: (index) {
              final session = daySessions[index];

              context.push(
                Routes.movementSessionDetailsScreen.replaceFirst(
                  ':sessionId',
                  session.id,
                ),
              );
            },
          ),
      ],
    );
  }

  SessionHistoryRow _rowFor(MovementSession session) {
    final end = session.endedAt == null ? '--:--' : _clock(session.endedAt!);

    final duration = session.duration ?? Duration.zero;

    return SessionHistoryRow(
      timeRange: '${_clock(session.startedAt)} - $end',
      duration: '${duration.inHours}h ${duration.inMinutes.remainder(60)}m',
      movementCount: session.movementCount,
    );
  }

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static String _clock(DateTime time) =>
      '${time.hour.toString().padLeft(2, '0')}:'
      '${time.minute.toString().padLeft(2, '0')}';

  static String _dayLabel(DateTime date) =>
      '${_months[date.month - 1]} ${date.day}';

  static String _monthAbbr(DateTime date) => _months[date.month - 1];

  static String _fullDayLabel(DateTime date) =>
      '${_weekdays[date.weekday - 1]}, '
      '${_months[date.month - 1]} ${date.day}';
}
