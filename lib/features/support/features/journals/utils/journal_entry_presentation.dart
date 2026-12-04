import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:flutter/material.dart';

/// How each entry type looks. Replaces the three free functions
/// (journalEntryTypeLabel / Icon / Color): use type.label, type.icon, type.color.
extension JournalEntryTypePresentation on JournalEntryType {
  String get label => switch (this) {
    JournalEntryType.privateQuestion => 'Private question',
    JournalEntryType.assessmentHistory => 'Assessment',
    JournalEntryType.moodNote => 'Mood note',
    JournalEntryType.privateReflection => 'Personal reflection',
    JournalEntryType.savedSupportInfo => 'Saved support',
  };

  IconData get icon => switch (this) {
    JournalEntryType.privateQuestion => Icons.question_answer_outlined,
    JournalEntryType.assessmentHistory => Icons.assignment_outlined,
    JournalEntryType.moodNote => Icons.spa_outlined,
    JournalEntryType.privateReflection => Icons.eco_outlined,
    JournalEntryType.savedSupportInfo => Icons.bookmark_outline_rounded,
  };

  Color get color => switch (this) {
    JournalEntryType.privateQuestion => AppColor.deepLavender,
    JournalEntryType.assessmentHistory => AppColor.mutedRose,
    JournalEntryType.moodNote => AppColor.softSage,
    JournalEntryType.privateReflection => AppColor.primaryDeep,
    JournalEntryType.savedSupportInfo => AppColor.deepPlum,
  };
}

extension JournalEntryDisplay on JournalEntry {
  /// The title, or the type label when no title was written.
  String get displayTitle =>
      title?.trim().isNotEmpty == true ? title! : entryType.label;
}
