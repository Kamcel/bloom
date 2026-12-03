
import 'package:bloom/features/support/features/journal/data/local/journal_local_data_source.dart';
import 'package:bloom/features/support/features/journal/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journal/data/repository/journal_repository.dart';

class JournalRepositoryImplementation implements JournalRepository {
  const JournalRepositoryImplementation({
    required JournalLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final JournalLocalDataSource _localDataSource;

  @override
  Future<void> createEntry(JournalEntry entry) {
    return _localDataSource.insertEntry(entry);
  }

  @override
  Future<JournalEntry?> getEntryById(String id) {
    return _localDataSource.getEntryById(id);
  }

  @override
  Future<List<JournalEntry>> getAllEntries() {
    return _localDataSource.getAllEntries();
  }

  @override
  Stream<List<JournalEntry>> watchAllEntries() {
    return _localDataSource.watchAllEntries();
  }

  @override
  Future<bool> updateEntry(JournalEntry entry) {
    final updatedEntry = entry.copyWith(
      updatedAt: DateTime.now(),
    );

    return _localDataSource.updateEntry(updatedEntry);
  }

  @override
  Future<bool> deleteEntry(String id) {
    return _localDataSource.deleteEntry(id);
  }
}
