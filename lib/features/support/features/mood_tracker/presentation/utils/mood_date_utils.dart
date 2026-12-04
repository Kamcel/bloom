import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:intl/intl.dart';

/// The 'YYYY-MM-DD' key your data layer uses for one local calendar day.
String moodDateKey(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

/// Local midnight of the entry's calendar day.
DateTime moodEntryDay(MoodEntry entry) => DateTime.parse(entry.date);
