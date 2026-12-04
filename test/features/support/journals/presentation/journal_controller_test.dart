import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/data/repository/journal_repository.dart';
import 'package:bloom/features/support/features/journals/presentation/controllers/journal_controller.dart';
import 'package:bloom/features/support/features/journals/presentation/provider/journal_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeJournalRepository implements JournalRepository {
  final Map<String, JournalEntry> entries = {};
  Object? error;
  bool deleteResult = true;
  bool updateResult = true;

  void _throwIfNeeded() {
    final failure = error;
    if (failure != null) throw failure;
  }

  @override
  Future<void> createEntry(JournalEntry entry) async {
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
    if (!entries.containsKey(entry.id) || !updateResult) return false;
    entries[entry.id] = entry;
    return true;
  }

  @override
  Future<bool> deleteEntry(String id) async {
    _throwIfNeeded();
    if (!deleteResult || !entries.containsKey(id)) return false;
    entries.remove(id);
    return true;
  }
}

JournalEntry _entry({String id = 'entry-1', String body = 'A journal note.'}) =>
    JournalEntry(
      id: id,
      entryType: JournalEntryType.privateReflection,
      body: body,
      createdAt: DateTime.utc(2026, 12, 1),
    );

void main() {
  late ProviderContainer container;
  late FakeJournalRepository repository;

  setUp(() {
    repository = FakeJournalRepository();
    container = ProviderContainer(
      overrides: [journalRepositoryProvider.overrideWithValue(repository)],
    );
  });

  tearDown(() => container.dispose());

  Future<void> initialiseController() async {
    await container.read(journalControllerProvider.future);
  }

  group('JournalController', () {
    test('creates an entry', () async {
      await initialiseController();
      final entry = _entry();

      await container.read(journalControllerProvider.notifier).createEntry(entry);

      expect(repository.entries[entry.id], entry);
      expect(container.read(journalControllerProvider).hasError, isFalse);
    });

    test('updates an entry', () async {
      await initialiseController();
      final original = _entry();
      repository.entries[original.id] = original;
      final updated = original.copyWith(body: 'Updated thoughts.');

      final result = await container
          .read(journalControllerProvider.notifier)
          .updateEntry(updated);

      expect(result, isTrue);
      expect(repository.entries[original.id]?.body, 'Updated thoughts.');
    });

    test('returns false when update does not affect an entry', () async {
      await initialiseController();

      final result = await container
          .read(journalControllerProvider.notifier)
          .updateEntry(_entry(id: 'missing'));

      expect(result, isFalse);
      expect(container.read(journalControllerProvider).hasError, isFalse);
    });

    test('deletes an entry and reports success', () async {
      await initialiseController();
      repository.entries['entry-1'] = _entry();

      final result = await container
          .read(journalControllerProvider.notifier)
          .deleteEntry('entry-1');

      expect(result, isTrue);
      expect(repository.entries, isEmpty);
      expect(container.read(journalControllerProvider).hasError, isFalse);
    });

    test('returns false when the repository reports no deleted row', () async {
      await initialiseController();
      repository.entries['entry-1'] = _entry();
      repository.deleteResult = false;

      final result = await container
          .read(journalControllerProvider.notifier)
          .deleteEntry('entry-1');

      expect(result, isFalse);
      expect(repository.entries, contains('entry-1'));
    });

    test('stores an error when creation fails', () async {
      await initialiseController();
      repository.error = StateError('disk full');

      await container
          .read(journalControllerProvider.notifier)
          .createEntry(_entry());

      expect(container.read(journalControllerProvider).hasError, isTrue);
    });

    test('returns false and stores an error when deletion throws', () async {
      await initialiseController();
      repository.entries['entry-1'] = _entry();
      repository.error = StateError('database unavailable');

      final result = await container
          .read(journalControllerProvider.notifier)
          .deleteEntry('entry-1');

      expect(result, isFalse);
      expect(container.read(journalControllerProvider).hasError, isTrue);
      expect(repository.entries, contains('entry-1'));
    });
  });
}
