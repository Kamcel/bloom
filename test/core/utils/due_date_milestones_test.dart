import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/widgets/due_date_milestones.dart';

import 'package:flutter_test/flutter_test.dart';

void main() {
  group('12-week milestone', () {
    // LMP 24 Sep 2026 with a 28-day cycle.
    final edd = DateTime.utc(2027, 7, 1);

    test('is EDD - 196 days, which is LMP + 84 days', () {
      final lmp = DateTime.utc(2026, 9, 24);

      expect(twelveWeeksDate(edd), DateTime.utc(2026, 12, 17));
      expect(twelveWeeksDate(edd), lmp.add(const Duration(days: 84)));
    });

    test('counts down and flips on the day itself', () {
      expect(daysUntilTwelveWeeks(edd, now: DateTime.utc(2026, 12, 16)), 1);
      expect(
        hasReachedTwelveWeeks(edd, now: DateTime.utc(2026, 12, 16)),
        isFalse,
      );

      expect(daysUntilTwelveWeeks(edd, now: DateTime.utc(2026, 12, 17)), 0);
      expect(
        hasReachedTwelveWeeks(edd, now: DateTime.utc(2026, 12, 17)),
        isTrue,
      );

      expect(daysUntilTwelveWeeks(edd, now: DateTime.utc(2026, 12, 20)), -3);
    });

    test('matches core gestationalAge: 12w0d exactly on that date', () {
      final age = gestationalAge(edd, now: DateTime.utc(2026, 12, 17));

      expect(age.weeks, 12);
      expect(age.days, 0);
    });

    test('works across a year boundary', () {
      // LMP 31 Mar 2026 -> EDD 5 Jan 2027.
      expect(
        twelveWeeksDate(DateTime.utc(2027, 1, 5)),
        DateTime.utc(2026, 6, 23),
      );
    });

    test('works across a leap day', () {
      // LMP 26 May 2027 -> EDD 1 Mar 2028 (29 Feb 2028 is in between).
      expect(
        twelveWeeksDate(DateTime.utc(2028, 3, 1)),
        DateTime.utc(2027, 8, 18),
      );
    });

    test('ignores time of day and returns a UTC date, not a timestamp', () {
      final result = twelveWeeksDate(DateTime(2027, 7, 1, 23, 59));

      expect(result, DateTime.utc(2026, 12, 17));
      expect(result.isUtc, isTrue);
    });
  });
}
