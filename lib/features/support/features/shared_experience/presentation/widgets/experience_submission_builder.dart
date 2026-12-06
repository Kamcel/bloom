import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/utils/experience_constants.dart';
import 'package:uuid/uuid.dart';

/// Builds the submission from the write screen. Always without consent: that
/// is only added on the review screen, after the mother agrees.
ExperienceSubmission buildSubmission({
  ExperienceSubmission? existing,
  required String title,
  required String story,
  required ExperienceCategory category,
  required ExperienceAttribution attribution,
  String? displayName,
  String? authorId,
  DateTime? now,
}) {
  final time = now ?? DateTime.now();
  final name = displayName?.trim() ?? '';
  final storedName =
      attribution == ExperienceAttribution.named && name.isNotEmpty
      ? name
      : null;

  if (existing == null) {
    return ExperienceSubmission(
      id: const Uuid().v4(),
      authorId: authorId,
      title: title.trim(),
      story: story.trim(),
      category: category,
      attribution: attribution,
      displayName: storedName,
      createdAt: time,
      updatedAt: time,
    );
  }

  return existing.copyWith(
    title: title.trim(),
    story: story.trim(),
    category: category,
    attribution: attribution,
    displayName: storedName,
  );
}

/// Records explicit consent and the wording version the mother agreed to.
ExperienceSubmission withConsent(ExperienceSubmission submission) {
  return submission.copyWith(
    consentToPublish: true,
    consentVersion: kExperienceConsentVersion,
  );
}
