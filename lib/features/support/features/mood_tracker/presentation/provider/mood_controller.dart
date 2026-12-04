import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/repository/mood_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'mood_provider.dart';

part 'mood_controller.g.dart';

@riverpod
class MoodController extends _$MoodController {
  @override
  FutureOr<void> build() {}

  MoodRepository get _repository => ref.read(moodRepositoryProvider);

  /// Saves a mood entry or updates today's existing entry.
  Future<MoodEntry> saveMood(MoodEntry entry) async {
    state = const AsyncLoading();

    try {
      final savedEntry = await _repository.saveEntry(entry);
      state = const AsyncData(null);
      return savedEntry;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  /// Deletes a mood entry.
  Future<void> deleteMood(String id) async {
    state = const AsyncLoading();

    try {
      final deleted = await _repository.deleteEntry(id);

      if (!deleted) {
        throw StateError('Mood entry not found.');
      }

      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }
}