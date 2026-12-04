import 'package:freezed_annotation/freezed_annotation.dart';

import 'mood_type.dart';

part 'mood_entry.freezed.dart';

@freezed
abstract class MoodEntry with _$MoodEntry {
  const factory MoodEntry({
    required String id,

    /// Local calendar date in YYYY-MM-DD format.
    required String date,

    required DateTime createdAt,
    required MoodType mood,
    String? note,
    @Default(false) bool offeredSupport,
    @Default(MoodSupportResponse.none)
    MoodSupportResponse supportResponse,
    String? journalEntryId,
  }) = _MoodEntry;
}