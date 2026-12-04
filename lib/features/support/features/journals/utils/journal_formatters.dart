import 'package:intl/intl.dart';

/// "Mar 4", used on cards.
String formatEntryDay(DateTime date) => DateFormat('MMM d').format(date);

/// "Tuesday, March 4, 2025 • 09:30 AM", used on the detail screen.
String formatEntryTimestamp(DateTime date) =>
    DateFormat('EEEE, MMMM d, yyyy • hh:mm a').format(date);
