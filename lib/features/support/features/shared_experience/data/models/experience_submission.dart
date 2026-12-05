
import 'package:freezed_annotation/freezed_annotation.dart';

import 'experience_category.dart';
import 'experience_status.dart';

part 'experience_submission.freezed.dart';

@freezed
abstract class ExperienceSubmission with _$ExperienceSubmission {
  const factory ExperienceSubmission({
    required String id,

    // Null while the mother is not authenticated.
    String? authorId,

    required String title,
    required String story,
    required ExperienceCategory category,

    @Default(ExperienceAttribution.anonymous)
    ExperienceAttribution attribution,

    // Required when attribution is named.
    String? displayName,

    // Consent must be explicitly granted.
    @Default(false)
    bool consentToPublish,

    required String consentVersion,

    required DateTime createdAt,
    required DateTime updatedAt,

    @Default(ExperienceModerationStatus.draft)
    ExperienceModerationStatus moderationStatus,

    @Default(ExperienceSyncStatus.pending)
    ExperienceSyncStatus syncStatus,

    // Private feedback from the moderation team.
    String? moderationFeedback,
  }) = _ExperienceSubmission;
}
