import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_filter.dart';
import 'package:flutter_test/flutter_test.dart';

JournalEntry _entry({
  required String id,
  required String? title,
  required String body,
  required JournalEntryType type,
}) => JournalEntry(
  id: id,
  entryType: type,
  title: title,
  body: body,
  createdAt: DateTime.utc(2026, 12, 1),
);

void main() {
  final entries = [
    _entry(
      id: '1',
      title: 'A calm morning',
      body: 'I felt peaceful.',
      type: JournalEntryType.moodNote,
    ),
    _entry(
      id: '2',
      title: 'Questions for my doctor',
      body: 'I want to ask about sleep.',
      type: JournalEntryType.privateQuestion,
    ),
    _entry(
      id: '3',
      title: null,
      body: 'Today was a calm day.',
      type: JournalEntryType.privateReflection,
    ),
  ];

  group('JournalFilter', () {
    test('is inactive with no query or type', () {
      expect(const JournalFilter().isActive, isFalse);
    });

    test('is active when a query or type is selected', () {
      expect(const JournalFilter(query: 'calm').isActive, isTrue);
      expect(
        const JournalFilter(type: JournalEntryType.moodNote).isActive,
        isTrue,
      );
    });

    test('searches titles and bodies without case sensitivity', () {
      expect(
        const JournalFilter(query: 'CALM')
            .apply(entries)
            .map((entry) => entry.id)
            .toList(),
        ['1', '3'],
      );
    });

    test('trims whitespace around the search query', () {
      expect(
        const JournalFilter(query: '  doctor  ')
            .apply(entries)
            .map((entry) => entry.id)
            .toList(),
        ['2'],
      );
    });

    test('matches entries without a title using their body', () {
      expect(
        const JournalFilter(query: 'calm')
            .apply(entries)
            .map((entry) => entry.id)
            .toList(),
        ['1', '3'],
      );
    });

    test('filters by entry type', () {
      expect(
        const JournalFilter(type: JournalEntryType.privateQuestion)
            .apply(entries)
            .map((entry) => entry.id)
            .toList(),
        ['2'],
      );
    });

    test('combines search and type filters', () {
      expect(
        const JournalFilter(
          query: 'calm',
          type: JournalEntryType.moodNote,
        ).apply(entries).map((entry) => entry.id).toList(),
        ['1'],
      );
    });

    test('returns an empty list when there are no matches', () {
      expect(const JournalFilter(query: 'not found').apply(entries), isEmpty);
    });

    test('withQuery preserves the selected type', () {
      final filter = const JournalFilter(
        type: JournalEntryType.moodNote,
      ).withQuery('calm');

      expect(filter.type, JournalEntryType.moodNote);
      expect(filter.query, 'calm');
    });

    test('withType preserves the search query', () {
      final filter = const JournalFilter(query: 'calm').withType(
        JournalEntryType.moodNote,
      );

      expect(filter.query, 'calm');
      expect(filter.type, JournalEntryType.moodNote);
    });
  });
}
