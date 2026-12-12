/// A fruit or object comparison for the baby's size, e.g. an eggplant.
class BabySize {
  const BabySize({required this.name, this.assetPath});

  /// The plain name, e.g. "eggplant". The caption adds "an" or "a" itself.
  final String name;

  /// Bundled image for it, e.g. "assets/fruits/eggplant.png". Null shows a
  /// gentle icon instead.
  final String? assetPath;
}

/// Looks up the fruit comparison for a completed week of pregnancy.
///
/// This is the one place to connect the pregnancy week content (the JSON with
/// the fruit sizes and image paths). It returns null until that is wired, and
/// the Home card then shows "Your baby is growing" with an icon, so nothing is
/// ever invented.
///
/// Weeks with no approved fruit (for example 39 and 40) should return null
/// too.
BabySize? babySizeForWeek(int completedWeeks) {
  // TODO(bloom): read the week's fruit name and image from the pregnancy week
  // content and return BabySize(name: ..., assetPath: ...).
  return null;
}
