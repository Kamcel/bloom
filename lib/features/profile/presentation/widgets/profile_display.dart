import 'package:bloom/features/profile/data/models/user_profile.dart';

/// Initials for the avatar fallback: "Marcel Obi" is "MO", "marcel" is "M".
/// Empty when there is no usable name.
String initialsFor(String? name) {
  final words = (name ?? '')
      .trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .toList();

  if (words.isEmpty) return '';
  if (words.length == 1) return words.first[0].toUpperCase();
  return '${words.first[0]}${words.last[0]}'.toUpperCase();
}

/// "Plateau, Nigeria". Uses the city, or the state if there is no city, then
/// the country. Null if she hasn't added any of them.
String? locationLine(UserProfile? profile) {
  if (profile == null) return null;

  String? clean(String? value) {
    final text = value?.trim();
    return (text == null || text.isEmpty) ? null : text;
  }

  final parts = [
    clean(profile.city) ?? clean(profile.state),
    clean(profile.country),
  ].whereType<String>().toList();

  return parts.isEmpty ? null : parts.join(', ');
}
