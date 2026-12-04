import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/support/features/journals/data/local/journal_local_data_source.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/repository/journal_repository.dart';
import 'package:bloom/features/support/features/journals/data/repository/journal_repository_implementation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'journal_provider.g.dart';

@riverpod
JournalLocalDataSource journalLocalDataSource(Ref ref) {
  final database = ref.watch(appDatabaseProvider);

  return JournalLocalDataSourceImpl(database.journalDao);
}

@riverpod
JournalRepository journalRepository(Ref ref) {
  final localDataSource = ref.watch(journalLocalDataSourceProvider);

  return JournalRepositoryImplementation(
    localDataSource: localDataSource,
  );
}

@riverpod
Stream<List<JournalEntry>> journalEntries(Ref ref) {
  final repository = ref.watch(journalRepositoryProvider);

  return repository.watchAllEntries();
}

@riverpod
Future<JournalEntry?> journalEntry(Ref ref, String id) {
  final repository = ref.watch(journalRepositoryProvider);

  return repository.getEntryById(id);
}