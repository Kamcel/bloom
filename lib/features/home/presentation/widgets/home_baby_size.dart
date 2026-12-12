import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';

/// A fruit comparison for the baby's current size.
class BabySize {
  const BabySize({required this.name, this.assetPath});

  final String name;
  final String? assetPath;
}

/// Finds the fruit comparison for the current completed pregnancy week.
BabySize? babySizeForWeek(int completedWeeks, List<PregnancyWeekData> weeks) {
  for (final week in weeks) {
    if (week.weekNumber != completedWeeks) continue;

    final fruitName = week.fruitName.trim();

    // Early pregnancy weeks have no meaningful fruit comparison.
    if (fruitName.isEmpty ||
        fruitName.toLowerCase().contains('no size comparison')) {
      return null;
    }

    return BabySize(name: fruitName, assetPath: week.fruitAssetPath);
  }

  return null;
}
