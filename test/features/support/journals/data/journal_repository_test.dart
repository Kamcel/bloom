import 'package:bloom/features/support/features/journals/data/local/journal_local_data_source.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/data/repository/journal_repository_implementation.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeJournalLocalDataSource implements JournalLocalDataSource {
  final Map<String, JournalEntry> entries = {};
  Object? error;

  void _throwIfNeeded() {
    final failure = error;
    if (failure != null) throw failure;
  }

  @override
  Future<void> insertEntry(JournalEntry entry) async {
    _throwIfNeeded();
    entries[entry.id] = entry;
  }

  @override
  Future<JournalEntry?> getEntryById(String id) async {
    _throwIfNeeded();
    return entries[id];
  }

  @override
  Future<List<JournalEntry>> getAllEntries() async {
    _throwIfNeeded();
    return entries.values.toList();
  }

  @override
  Stream<List<JournalEntry>> watchAllEntries() async* {
    _throwIfNeeded();
    yield entries.values.toList();
  }

  @override
  Future<bool> updateEntry(JournalEntry entry) async {
    _throwIfNeeded();
    if (!entries.containsKey(entry.id)) return false;
    entries[entry.id] = entry;
    return true;
  }

  @override
  Future<bool> deleteEntry(String id) async {
    _throwIfNeeded();
    return entries.remove(id) != null;
  }
}

JournalEntry _entry({
  String id = 'entry-1',
  String body = 'A journal note.',
  DateTime? updatedAt,
}) => JournalEntry(
  id: id,
  entryType: JournalEntryType.privateReflection,
  body: body,
  createdAt: DateTime.utc(2026, 12, 1),
  updatedAt: updatedAt,
);

void main() {
  late FakeJournalLocalDataSource local;
  late JournalRepositoryImplementation repository;

  setUp(() {
    local = FakeJournalLocalDataSource();
    repository = JournalRepositoryImplementation(localDataSource: local);
  });

  group('JournalRepositoryImplementation', () {
    test('creates an entry through the local data source', () async {
      final entry = _entry();

      await repository.createEntry(entry);

      expect(local.entries[entry.id], entry);
    });

    test('forwards get-by-id and get-all requests', () async {
      final entry = _entry();
      local.entries[entry.id] = entry;

      expect(await repository.getEntryById(entry.id), entry);
      expect(await repository.getAllEntries(), [entry]);
    });

    test('forwards the entries stream', () async {
      final entry = _entry();
      local.entries[entry.id] = entry;

      expect(await repository.watchAllEntries().first, [entry]);
    });

    test('updates an entry and sets updatedAt', () async {
      final entry = _entry();
      local.entries[entry.id] = entry;

      final before = DateTime.now();
      expect(await repository.updateEntry(entry.copyWith(body: 'Edited.')), isTrue);
      final saved = local.entries[entry.id]!;

      expect(saved.body, 'Edited.');
      expect(saved.updatedAt, isNotNull);
      expect(saved.updatedAt!.isBefore(before), isFalse);
      expect(saved.updatedAt!.isAfter(DateTime.now()), isFalse);
    });

    test('returns false when the local source cannot update the entry',
        () async {
      expect(await repository.updateEntry(_entry(id: 'missing')), isFalse);
    });

    test('deletes an existing entry', () async {
      local.entries['entry-1'] = _entry();

      expect(await repository.deleteEntry('entry-1'), isTrue);
      expect(local.entries, isEmpty);
    });

    test('returns false when the entry to delete does not exist', () async {
      expect(await repository.deleteEntry('missing'), isFalse);
    });

    test('propagates local data-source failures', () async {
      local.error = StateError('database unavailable');

      await expectLater(
        repository.getAllEntries(),
        throwsA(isA<StateError>()),
      );
    });
  });
}
