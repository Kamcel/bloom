import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_status.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class ExperienceSubmissionRemoteDataSource {
  Future<void> submitForReview(ExperienceSubmission submission);
}

class ExperienceSubmissionRemoteDataSourceImpl
    implements ExperienceSubmissionRemoteDataSource {
  ExperienceSubmissionRemoteDataSourceImpl(this._client);

  final SupabaseClient _client;

  @override
  Future<void> submitForReview(ExperienceSubmission submission) async {
    if (!submission.consentToPublish) {
      throw StateError('Publishing consent is required.');
    }

    if (submission.moderationStatus != ExperienceModerationStatus.pending) {
      throw StateError('Only pending submissions can be uploaded.');
    }

    if (submission.attribution.name == 'named' &&
        (submission.displayName == null ||
            submission.displayName!.trim().isEmpty)) {
      throw StateError('A display name is required for named attribution.');
    }

    final currentUser = _client.auth.currentUser;

    if (currentUser == null) {
      throw StateError('Authentication is required to submit an experience.');
    }

    if (submission.authorId != null && submission.authorId != currentUser.id) {
      throw StateError(
        'Submission author does not match the signed-in account.',
      );
    }

    // Check whether this submission was already uploaded.
    // This makes retrying after a network interruption safer.
    final existing = await _client
        .from('experience_submissions')
        .select('id, author_id')
        .eq('id', submission.id)
        .maybeSingle();

    if (existing != null) {
      if (existing['author_id'] != currentUser.id) {
        throw StateError('This submission ID belongs to another account.');
      }

      return;
    }

    await _client.from('experience_submissions').insert({
      'id': submission.id,
      'author_id': currentUser.id,
      'title': submission.title.trim(),
      'story': submission.story.trim(),
      'category': submission.category.name,
      'attribution': submission.attribution.name,
      'display_name': submission.attribution.name == 'named'
          ? submission.displayName?.trim()
          : null,
      'consent_to_publish': submission.consentToPublish,
      'consent_version': submission.consentVersion,
      'moderation_status': ExperienceModerationStatus.pending.name,
      'created_at': submission.createdAt.toUtc().toIso8601String(),
      'updated_at': submission.updatedAt.toUtc().toIso8601String(),
    });
  }
}
