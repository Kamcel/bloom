import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/features/support/features/journals/data/local/journal_local_data_source.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

JournalEntry _entry({
  String id = 'entry-1',
  String? title = 'A quiet morning',
  String body = 'Today I took a moment to breathe.',
  DateTime? createdAt,
  DateTime? updatedAt,
}) => JournalEntry(
  id: id,
  entryType: JournalEntryType.privateReflection,
  title: title,
  body: body,
  createdAt: createdAt ?? DateTime.utc(2026, 12, 1, 9),
  updatedAt: updatedAt,
);

void main() {
  late AppDatabase database;
  late JournalLocalDataSourceImpl dataSource;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    dataSource = JournalLocalDataSourceImpl(database.journalDao);
  });

  tearDown(() => database.close());

  group('JournalLocalDataSource', () {
    test('inserts an entry and retrieves it by id', () async {
      final entry = _entry();

      await dataSource.insertEntry(entry);

      expect(await dataSource.getEntryById(entry.id), entry);
    });

    test('returns null when an id does not exist', () async {
      expect(await dataSource.getEntryById('missing'), isNull);
    });

    test('returns all entries newest first', () async {
      final older = _entry(id: 'older', createdAt: DateTime.utc(2026, 11, 30));
      final newer = _entry(id: 'newer', createdAt: DateTime.utc(2026, 12, 2));

      await dataSource.insertEntry(older);
      await dataSource.insertEntry(newer);

      expect(
        (await dataSource.getAllEntries()).map((entry) => entry.id).toList(),
        ['newer', 'older'],
      );
    });

    test('persists optional and linked-entity fields', () async {
      final entry = JournalEntry(
        id: 'linked',
        entryType: JournalEntryType.moodNote,
        body: 'I felt calm today.',
        createdAt: DateTime.utc(2026, 12, 1),
        updatedAt: DateTime.utc(2026, 12, 2),
        linkedEntityType: JournalLinkedEntityType.moodEntry,
        linkedEntityId: 'mood-123',
      );

      await dataSource.insertEntry(entry);

      expect(await dataSource.getEntryById('linked'), entry);
    });

    test('updates an existing entry', () async {
      await dataSource.insertEntry(_entry());

      final updated = _entry(
        title: 'A better morning',
        body: 'I felt more settled today.',
        updatedAt: DateTime.utc(2026, 12, 2),
      );

      expect(await dataSource.updateEntry(updated), isTrue);
      expect(await dataSource.getEntryById(updated.id), updated);
    });

    test('returns false when updating an unknown id', () async {
      expect(await dataSource.updateEntry(_entry(id: 'missing')), isFalse);
    });

    test('deletes an existing entry', () async {
      await dataSource.insertEntry(_entry());

      expect(await dataSource.deleteEntry('entry-1'), isTrue);
      expect(await dataSource.getEntryById('entry-1'), isNull);
      expect(await dataSource.getAllEntries(), isEmpty);
    });

    test('returns false when deleting an unknown id', () async {
      expect(await dataSource.deleteEntry('missing'), isFalse);
    });

    test(
      'watchAllEntries emits changes after insert, update and delete',
      () async {
        final emissions = dataSource.watchAllEntries().take(4).toList();

        await Future<void>.delayed(Duration.zero);
        await dataSource.insertEntry(_entry());
        await dataSource.updateEntry(
          _entry(title: 'Updated title', updatedAt: DateTime.utc(2026, 12, 2)),
        );
        await dataSource.deleteEntry('entry-1');

        final values = await emissions;

        expect(values[0], isEmpty);
        expect(values[1].map((entry) => entry.id), ['entry-1']);
        expect(values[2].single.title, 'Updated title');
        expect(values[3], isEmpty);
      },
    );
  });
}
