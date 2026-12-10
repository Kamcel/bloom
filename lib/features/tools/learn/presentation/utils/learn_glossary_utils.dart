import 'package:bloom/features/tools/learn/domain/models/learn_entry.dart';

/// Glossary terms grouped by first letter, A to Z.
///
/// Pure Dart so it can be tested without Flutter. The repository returns
/// entries in file order, so the screen sorts and groups here.
class GlossarySections {
  const GlossarySections._(this.sections);

  /// Letter -> entries, in alphabetical order of both.
  final Map<String, List<LearnEntry>> sections;

  factory GlossarySections.from(Iterable<LearnEntry> entries) {
    final sorted = entries.toList()
      ..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));

    final grouped = <String, List<LearnEntry>>{};
    for (final entry in sorted) {
      grouped.putIfAbsent(letterFor(entry), () => []).add(entry);
    }
    return GlossarySections._(grouped);
  }

  /// Letters that have at least one term, in order.
  List<String> get letters => sections.keys.toList(growable: false);

  bool hasLetter(String letter) => sections.containsKey(letter);

  int get termCount =>
      sections.values.fold(0, (total, list) => total + list.length);

  static const List<String> alphabet = [
    'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', //
    'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z',
  ];

  /// The entry's own `initial` if it has one, otherwise the first letter of
  /// the title. Anything that isn't A to Z is filed under '#'.
  static String letterFor(LearnEntry entry) {
    final raw = (entry.initial ?? entry.title).trim();
    if (raw.isEmpty) return '#';
    final letter = raw[0].toUpperCase();
    return alphabet.contains(letter) ? letter : '#';
  }
}
