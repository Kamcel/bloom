import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_progress.dart';

import 'package:bloom/features/tools/presentation/widgets/tool_status_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('careCircleStatus', () {
    test('invites her to start when nothing is saved', () {
      expect(careCircleStatus(0), 'Add the people you trust');
    });

    test('counts saved contacts out of the five slots', () {
      expect(careCircleStatus(1), '1 of 5 saved');
      expect(careCircleStatus(5), '5 of 5 saved');
    });
  });

  group('checklistStatus', () {
    test('covers empty, in progress and complete', () {
      expect(
        checklistStatus(const ChecklistProgress(completed: 0, total: 0)),
        'Start your list',
      );
      expect(
        checklistStatus(const ChecklistProgress(completed: 5, total: 13)),
        '5 of 13 ticked off',
      );
      expect(
        checklistStatus(const ChecklistProgress(completed: 13, total: 13)),
        'All done',
      );
    });
  });

  group('dueDateStatus', () {
    test('shows the date, or asks for dates when there is none', () {
      expect(dueDateStatus('1 July 2027'), 'Due 1 July 2027');
      expect(dueDateStatus(null), 'Add your dates');
    });
  });
}
