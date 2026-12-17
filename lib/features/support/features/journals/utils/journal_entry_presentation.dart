import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension JournalEntryTypePresentation on JournalEntryType {
  String localizedLabel(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      JournalEntryType.privateQuestion => l10n.journalPrivateQuestion,
      JournalEntryType.assessmentHistory => l10n.journalAssessment,
      JournalEntryType.moodNote => l10n.journalMoodNote,
      JournalEntryType.privateReflection => l10n.journalPersonalReflection,
      JournalEntryType.savedSupportInfo => l10n.journalSavedSupport,
    };
  }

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
  String displayTitle(BuildContext context) {
    return title?.trim().isNotEmpty == true
        ? title!
        : entryType.localizedLabel(context);
  }
}
