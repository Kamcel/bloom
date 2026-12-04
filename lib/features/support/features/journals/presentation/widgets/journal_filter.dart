import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';

/// The search text and type chip currently applied. Pure and easy to test.
class JournalFilter {
  const JournalFilter({this.query = '', this.type});

  final String query;
  final JournalEntryType? type;

  bool get isActive => query.trim().isNotEmpty || type != null;

  JournalFilter withQuery(String value) =>
      JournalFilter(query: value, type: type);

  JournalFilter withType(JournalEntryType? value) =>
      JournalFilter(query: query, type: value);

  List<JournalEntry> apply(List<JournalEntry> entries) {
    final needle = query.trim().toLowerCase();

    return entries.where((entry) {
      final matchesType = type == null || entry.entryType == type;
      final matchesSearch =
          needle.isEmpty ||
          (entry.title?.toLowerCase().contains(needle) ?? false) ||
          entry.body.toLowerCase().contains(needle);

      return matchesType && matchesSearch;
    }).toList();
  }
}
