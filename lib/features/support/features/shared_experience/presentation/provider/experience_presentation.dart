import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_status.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_sync_status.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension ExperienceCategoryPresentation on ExperienceCategory {
  String get label => switch (this) {
    ExperienceCategory.pregnancyJourney => 'Pregnancy journey',
    ExperienceCategory.emotionalWellbeing => 'Emotional wellbeing',
    ExperienceCategory.physicalChanges => 'Physical changes',
    ExperienceCategory.relationships => 'Relationships',
    ExperienceCategory.antenatalCare => 'Antenatal care',
    ExperienceCategory.birthPreparation => 'Birth preparation',
    ExperienceCategory.labourAndBirth => 'Labour and birth',
  };

  String localizedLabel(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      ExperienceCategory.pregnancyJourney => l10n.experienceCategoryPregnancy,
      ExperienceCategory.emotionalWellbeing => l10n.experienceCategoryEmotional,
      ExperienceCategory.physicalChanges => l10n.experienceCategoryPhysical,
      ExperienceCategory.relationships => l10n.experienceCategoryRelationships,
      ExperienceCategory.antenatalCare => l10n.experienceCategoryAntenatal,
      ExperienceCategory.birthPreparation => l10n.experienceCategoryBirthPrep,
      ExperienceCategory.labourAndBirth => l10n.experienceCategoryLabour,
    };
  }

  IconData get icon => switch (this) {
    ExperienceCategory.pregnancyJourney => Icons.timeline_rounded,
    ExperienceCategory.emotionalWellbeing => Icons.spa_outlined,
    ExperienceCategory.physicalChanges => Icons.accessibility_new_rounded,
    ExperienceCategory.relationships => Icons.diversity_1_outlined,
    ExperienceCategory.antenatalCare => Icons.medical_services_outlined,
    ExperienceCategory.birthPreparation => Icons.checklist_rounded,
    ExperienceCategory.labourAndBirth => Icons.favorite_outline_rounded,
  };

  Color color(BuildContext context) => switch (this) {
    ExperienceCategory.pregnancyJourney => context.colors.primarySoft,
    ExperienceCategory.emotionalWellbeing => AppColor.deepLavender,
    ExperienceCategory.physicalChanges => AppColor.softSage,
    ExperienceCategory.relationships => AppColor.mutedRose,
    ExperienceCategory.antenatalCare => context.colors.secondary,
    ExperienceCategory.birthPreparation => AppColor.primaryDeep,
    ExperienceCategory.labourAndBirth => AppColor.deepPlum,
  };
}

extension ExperienceModerationPresentation on ExperienceModerationStatus {
  String get label => switch (this) {
    ExperienceModerationStatus.draft => 'Draft',
    ExperienceModerationStatus.pending => 'Pending review',
    ExperienceModerationStatus.underReview => 'Under review',
    ExperienceModerationStatus.approved => 'Published',
    ExperienceModerationStatus.rejected => 'Not published',
  };

  String localizedLabel(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      ExperienceModerationStatus.draft => l10n.experienceStatusDraft,
      ExperienceModerationStatus.pending => l10n.experienceStatusPending,
      ExperienceModerationStatus.underReview =>
        l10n.experienceStatusUnderReview,
      ExperienceModerationStatus.approved => l10n.experienceStatusPublished,
      ExperienceModerationStatus.rejected => l10n.experienceStatusNotPublished,
    };
  }

  String get description => switch (this) {
    ExperienceModerationStatus.draft =>
      'Only on this device. Nothing has been shared.',
    ExperienceModerationStatus.pending =>
      'Waiting for our team to take a look.',
    ExperienceModerationStatus.underReview =>
      'Our team is reading it carefully.',
    ExperienceModerationStatus.approved =>
      'Shared with other women. Thank you.',
    ExperienceModerationStatus.rejected => 'It wasn’t approved this time.',
  };

  String localizedDescription(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      ExperienceModerationStatus.draft => l10n.experienceStatusDraftDescription,
      ExperienceModerationStatus.pending =>
        l10n.experienceStatusPendingDescription,
      ExperienceModerationStatus.underReview =>
        l10n.experienceStatusUnderReviewDescription,
      ExperienceModerationStatus.approved =>
        l10n.experienceStatusPublishedDescription,
      ExperienceModerationStatus.rejected =>
        l10n.experienceStatusNotPublishedDescription,
    };
  }

  IconData get icon => switch (this) {
    ExperienceModerationStatus.draft => Icons.edit_note_rounded,
    ExperienceModerationStatus.pending => Icons.schedule_rounded,
    ExperienceModerationStatus.underReview => Icons.visibility_outlined,
    ExperienceModerationStatus.approved => Icons.check_circle_outline_rounded,
    ExperienceModerationStatus.rejected => Icons.info_outline_rounded,
  };

  Color color(BuildContext context) => switch (this) {
    ExperienceModerationStatus.draft => context.colors.textSecondary,
    ExperienceModerationStatus.pending => context.colors.secondary,
    ExperienceModerationStatus.underReview => context.colors.primary,
    ExperienceModerationStatus.approved => context.colors.success,
    ExperienceModerationStatus.rejected => AppColor.mutedRose,
  };
}

extension ExperienceSyncPresentation on ExperienceSyncStatus {
  String? get note => switch (this) {
    ExperienceSyncStatus.localOnly => null,
    ExperienceSyncStatus.pending => 'Waiting to upload',
    ExperienceSyncStatus.synced => null,
    ExperienceSyncStatus.failed =>
      'The upload didn’t go through. We’ll try again.',
  };

  String? localizedNote(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      ExperienceSyncStatus.localOnly => null,
      ExperienceSyncStatus.pending => l10n.experienceSyncPending,
      ExperienceSyncStatus.synced => null,
      ExperienceSyncStatus.failed => l10n.experienceSyncFailed,
    };
  }
}
