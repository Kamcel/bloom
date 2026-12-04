import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_provider.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Today's check-in, or null when there isn't one yet (or it is still
/// loading). Derived from the entries stream, so it updates after a save.
final todayMoodEntryProvider = Provider<MoodEntry?>((ref) {
  final today = moodDateKey(DateTime.now());

  return ref
      .watch(moodEntriesProvider)
      .when(
        data: (entries) => entries.where((e) => e.date == today).firstOrNull,
        loading: () => null,
        error: (_, __) => null,
      );
});
