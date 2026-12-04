import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/support/features/mood_tracker/data/local/mood_local_data_source.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/repository/mood_repository.dart';
import 'package:bloom/features/support/features/mood_tracker/data/repository/mood_repository_implementation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mood_provider.g.dart';

@riverpod
MoodLocalDataSource moodLocalDataSource(Ref ref) {
  final database = ref.watch(appDatabaseProvider);

  return MoodLocalDataSourceImpl(database.moodDao);
}

@riverpod
MoodRepository moodRepository(Ref ref) {
  final localDataSource = ref.watch(moodLocalDataSourceProvider);

  return MoodRepositoryImpl(localDataSource);
}

/// Watches the complete mood history.
@riverpod
Stream<List<MoodEntry>> moodEntries(Ref ref) {
  final repository = ref.watch(moodRepositoryProvider);

  return repository.watchAllEntries();
}

/// Retrieves a mother's mood entry for a specific date.
@riverpod
Future<MoodEntry?> moodEntryByDate(Ref ref, String date) {
  final repository = ref.watch(moodRepositoryProvider);

  return repository.getEntryByDate(date);
}
