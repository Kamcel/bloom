import 'package:bloom/core/utils/edd_calculator.dart';

/// The only milestone maths that core `edd_calculator.dart` doesn't already
/// have. Gestational age, days until due and trimester come straight from
/// core (`gestationalAge`, `daysUntilDue`, `trimester`).
///
/// A 40-week pregnancy is 280 days and 12 weeks is 84 days, so the 12-week
/// date is the EDD minus 196 days (the same as LMP + 84 days). Working back
/// from the EDD means it holds for every dating method, not just LMP.
const int _twelveWeeksBeforeDueDateDays = 280 - 84;

/// Estimated date of reaching 12 weeks, as a UTC calendar date.
DateTime twelveWeeksDate(DateTime edd) => dateOnly(
  edd,
).subtract(const Duration(days: _twelveWeeksBeforeDueDateDays));

/// Days from today to the 12-week date. Zero on the day, negative after it.
int daysUntilTwelveWeeks(DateTime edd, {DateTime? now}) => twelveWeeksDate(
  edd,
).difference(dateOnly(now ?? DateTime.now())).inDays;

bool hasReachedTwelveWeeks(DateTime edd, {DateTime? now}) =>
    daysUntilTwelveWeeks(edd, now: now) <= 0;
