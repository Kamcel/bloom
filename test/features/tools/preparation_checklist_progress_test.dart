import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_category.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';

import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_progress.dart';
import 'package:flutter_test/flutter_test.dart';

PreparationChecklistItem item(
  String id,
  PreparationChecklistCategory category, {
  bool done = false,
}) => PreparationChecklistItem(
  id: id,
  category: category,
  title: id,
  description: '',
  isCompleted: done,
);

void main() {
  group('ChecklistProgress', () {
    test('counts completed and total', () {
      final progress = ChecklistProgress.of([
        item('a', PreparationChecklistCategory.mothersBag, done: true),
        item('b', PreparationChecklistCategory.mothersBag),
        item('c', PreparationChecklistCategory.babysBag, done: true),
        item('d', PreparationChecklistCategory.babysBag),
      ]);

      expect(progress.completed, 2);
      expect(progress.total, 4);
      expect(progress.remaining, 2);
      expect(progress.fraction, 0.5);
      expect(progress.isComplete, isFalse);
      expect(progress.hasStarted, isTrue);
    });

    test('is complete only when everything is ticked', () {
      final progress = ChecklistProgress.of([
        item('a', PreparationChecklistCategory.mothersBag, done: true),
        item('b', PreparationChecklistCategory.babysBag, done: true),
      ]);

      expect(progress.isComplete, isTrue);
      expect(progress.fraction, 1);
    });

    test('an empty list is not complete and has no division by zero', () {
      final progress = ChecklistProgress.of(const []);

      expect(progress.total, 0);
      expect(progress.fraction, 0);
      expect(progress.isComplete, isFalse);
    });
  });

  group('groupByCategory', () {
    test('follows enum order, not list order', () {
      final grouped = groupByCategory([
        item('t', PreparationChecklistCategory.travelAndSupport),
        item('b', PreparationChecklistCategory.birthPlanning),
        item('m', PreparationChecklistCategory.mothersBag),
      ]);

      expect(grouped.keys.toList(), [
        PreparationChecklistCategory.birthPlanning,
        PreparationChecklistCategory.mothersBag,
        PreparationChecklistCategory.travelAndSupport,
      ]);
    });

    test('leaves out categories that have no items', () {
      final grouped = groupByCategory([
        item('m', PreparationChecklistCategory.mothersBag),
      ]);

      expect(grouped.keys, [PreparationChecklistCategory.mothersBag]);
      expect(
        grouped.containsKey(PreparationChecklistCategory.homePreparation),
        isFalse,
      );
    });

    test('keeps items in their original order within a category', () {
      final grouped = groupByCategory([
        item('second', PreparationChecklistCategory.babysBag),
        item('first', PreparationChecklistCategory.babysBag),
      ]);

      expect(grouped[PreparationChecklistCategory.babysBag]!.map((i) => i.id), [
        'second',
        'first',
      ]);
    });
  });

  group('encouragementFor', () {
    ChecklistProgress p(int done, int total) =>
        ChecklistProgress(completed: done, total: total);

    test('has a calm message for every stage', () {
      expect(encouragementFor(p(0, 0)), contains('will appear'));
      expect(encouragementFor(p(0, 10)), contains('no rush'));
      expect(encouragementFor(p(2, 10)), contains('start'));
      expect(encouragementFor(p(7, 10)), contains('on your way'));
      expect(encouragementFor(p(10, 10)), contains('Well done'));
    });
  });
}
