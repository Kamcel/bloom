import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_entry_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

JournalEntry _entry(String id) => JournalEntry(
  id: id,
  entryType: JournalEntryType.privateReflection,
  title: 'Entry $id',
  body: 'Thoughts for $id.',
  createdAt: DateTime.utc(2026, 12, 1),
);

void main() {
  group('JournalEntryList', () {
    testWidgets('shows the three most recent entries when collapsed',
        (tester) async {
      final entries = List.generate(5, (index) => _entry('$index'));

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: JournalEntryList(
              entries: entries,
              isFiltered: false,
              showAll: false,
              onToggleShowAll: () {},
              onOpenEntry: (_) {},
              onDeleteEntry: (_) async => true,
            ),
          ),
        ),
      );

      expect(find.text('Entry 0'), findsOneWidget);
      expect(find.text('Entry 1'), findsOneWidget);
      expect(find.text('Entry 2'), findsOneWidget);
      expect(find.text('Entry 3'), findsNothing);
      expect(find.text('View all'), findsOneWidget);
    });

    testWidgets('shows all entries when expanded', (tester) async {
      final entries = List.generate(5, (index) => _entry('$index'));

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: JournalEntryList(
              entries: entries,
              isFiltered: false,
              showAll: true,
              onToggleShowAll: () {},
              onOpenEntry: (_) {},
              onDeleteEntry: (_) async => true,
            ),
          ),
        ),
      );

      expect(find.text('Entry 4'), findsOneWidget);
      expect(find.text('Show less'), findsOneWidget);
    });

    testWidgets('uses the search-results heading when filtered',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: JournalEntryList(
              entries: [_entry('1')],
              isFiltered: true,
              showAll: false,
              onToggleShowAll: () {},
              onOpenEntry: (_) {},
              onDeleteEntry: (_) async => true,
            ),
          ),
        ),
      );

      expect(find.text('Search results'), findsOneWidget);
    });

    testWidgets('tapping a card invokes onOpenEntry', (tester) async {
      final entry = _entry('1');
      JournalEntry? opened;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: JournalEntryList(
              entries: [entry],
              isFiltered: false,
              showAll: false,
              onToggleShowAll: () {},
              onOpenEntry: (value) => opened = value,
              onDeleteEntry: (_) async => true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Entry 1'));
      expect(opened, entry);
    });

    testWidgets('a successful delete confirmation allows dismissal',
        (tester) async {
      final entry = _entry('1');
      var deleteCalls = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: JournalEntryList(
              entries: [entry],
              isFiltered: false,
              showAll: false,
              onToggleShowAll: () {},
              onOpenEntry: (_) {},
              onDeleteEntry: (_) async {
                deleteCalls++;
                return true;
              },
            ),
          ),
        ),
      );

      await tester.drag(find.text('Entry 1'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(deleteCalls, 1);
      expect(find.text('Entry 1'), findsNothing);
    });

    testWidgets('a cancelled or failed delete keeps the entry visible',
        (tester) async {
      final entry = _entry('1');

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: JournalEntryList(
              entries: [entry],
              isFiltered: false,
              showAll: false,
              onToggleShowAll: () {},
              onOpenEntry: (_) {},
              onDeleteEntry: (_) async => false,
            ),
          ),
        ),
      );

      await tester.drag(find.text('Entry 1'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(find.text('Entry 1'), findsOneWidget);
    });
  });
}
