/// Wording for the Home screen. Pure Dart, so it can be tested on its own.

enum DayPart { morning, afternoon, evening }

DayPart dayPartAt(DateTime now) {
  if (now.hour < 12) return DayPart.morning;
  if (now.hour < 17) return DayPart.afternoon;
  return DayPart.evening;
}

String greetingFor(DateTime now) {
  return switch (dayPartAt(now)) {
    DayPart.morning => 'Good Morning',
    DayPart.afternoon => 'Good Afternoon',
    DayPart.evening => 'Good Evening',
  };
}

/// "Lucia Okafor" becomes "Lucia". Null if there is no usable name.
String? firstNameOf(String? fullName) {
  final words = (fullName ?? '')
      .trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty);
  return words.isEmpty ? null : words.first;
}

/// "36 days to go", "1 day to go", "Due today", "Past your due date".
String daysToGoText(int daysUntilDue) {
  if (daysUntilDue > 1) return '$daysUntilDue days to go';
  if (daysUntilDue == 1) return '1 day to go';
  if (daysUntilDue == 0) return 'Due today';
  return 'Past your due date';
}

/// "and 3 days", "and 1 day", or null when it is exactly whole weeks.
String? extraDaysText(int days) {
  if (days <= 0) return null;
  return days == 1 ? 'and 1 day' : 'and $days days';
}

/// "veryHappy" becomes "very happy". For turning an enum name into words.
String humanise(String camelCase) {
  final spaced = camelCase.replaceAllMapped(
    RegExp(r'(?<=[a-z0-9])(?=[A-Z])'),
    (_) => ' ',
  );
  return spaced.toLowerCase();
}

/// "eggplant" becomes "an eggplant", "honeydew melon" becomes "a honeydew
/// melon". Leaves text that already starts with an article alone.
String withArticle(String name) {
  final text = name.trim().toLowerCase();
  if (text.isEmpty) return text;

  const articles = ['a ', 'an ', 'the '];
  if (articles.any(text.startsWith)) return text;

  const vowels = 'aeiou';
  return '${vowels.contains(text[0]) ? 'an' : 'a'} $text';
}

/// The line inside the progress ring.
String babyCaption(String? sizeName) {
  if (sizeName == null || sizeName.trim().isEmpty) {
    return 'Your baby is growing';
  }
  return 'Baby is the size of ${withArticle(sizeName)}!';
}
