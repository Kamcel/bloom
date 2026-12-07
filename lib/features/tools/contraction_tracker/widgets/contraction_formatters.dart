import 'package:intl/intl.dart';

/// 0:52 style clock, or 1:05:09 once past an hour. Never negative.
String formatClock(Duration duration) {
  final total = duration.inSeconds < 0 ? 0 : duration.inSeconds;
  final hours = total ~/ 3600;
  final minutes = (total % 3600) ~/ 60;
  final seconds = total % 60;
  final mm = minutes.toString().padLeft(2, '0');
  final ss = seconds.toString().padLeft(2, '0');

  return hours > 0 ? '$hours:$mm:$ss' : '$mm:$ss';
}

/// A stat that may not exist yet (no previous contraction, nothing recorded).
String formatStat(Duration? duration) =>
    duration == null ? '—' : formatClock(duration);

String formatTimeOfDay(DateTime time) => DateFormat('h:mm a').format(time);

String formatSessionStart(DateTime time) =>
    DateFormat('EEE, MMM d · h:mm a').format(time);

/// "1h 12m", "7 min" or "Under a minute".
String formatTrackedLength(Duration duration) {
  if (duration.inSeconds < 60) return 'Under a minute';
  if (duration.inHours >= 1) {
    return '${duration.inHours}h ${duration.inMinutes % 60}m';
  }
  return '${duration.inMinutes} min';
}

String contractionCountLabel(int count) =>
    count == 1 ? '1 contraction' : '$count contractions';
