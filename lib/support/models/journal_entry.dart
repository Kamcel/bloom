
import 'package:freezed_annotation/freezed_annotation.dart';

import 'journal_entry_type.dart';

part 'journal_entry.freezed.dart';

@freezed
abstract class JournalEntry with _$JournalEntry {
  const factory JournalEntry({
    required String id,
    required JournalEntryType entryType,
    String? title,
    required String body,
    required DateTime createdAt,
    DateTime? updatedAt,
    JournalLinkedEntityType? linkedEntityType,
    String? linkedEntityId,
  }) = _JournalEntry;
}
