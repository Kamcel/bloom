import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';

abstract interface class JournalRepository {
  Future<void> createEntry(JournalEntry entry);

  Future<JournalEntry?> getEntryById(String id);

  Future<List<JournalEntry>> getAllEntries();

  Stream<List<JournalEntry>> watchAllEntries();

  Future<bool> updateEntry(JournalEntry entry);

  Future<bool> deleteEntry(String id);
}
