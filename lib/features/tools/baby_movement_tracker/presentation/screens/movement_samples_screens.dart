import 'package:bloom/features/tools/baby_movement_tracker/presentation/screens/movement_history_screen.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_day_chart.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/session_history_group.dart';

/// Sample data for testing each screen in isolation (from the screenshots).
abstract final class MovementScreenSamples {
  static const List<MovementHistoryDay> historyDays = [
    MovementHistoryDay(
      dateLabel: 'Dec 7',
      rows: [
        SessionHistoryRow(
          timeRange: '18:12 - 18:12',
          duration: '0h 0m',
          movementCount: 10,
        ),
        SessionHistoryRow(
          timeRange: '18:12 - 20:12',
          duration: '2h 0m',
          movementCount: 1,
        ),
      ],
    ),
  ];

  static const List<MovementChartDay> chartDays = [
    MovementChartDay(weekday: 'Dec', dayNumber: '7', totalMinutes: 120),
    MovementChartDay(weekday: 'Dec', dayNumber: '8', totalMinutes: 0),
  ];
}
