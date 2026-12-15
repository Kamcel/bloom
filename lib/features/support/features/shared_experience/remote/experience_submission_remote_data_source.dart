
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

    if (submission.title.trim().isEmpty || submission.story.trim().isEmpty) {
      throw StateError('A title and story are required.');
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

    if (submission.authorId != null &&
        submission.authorId != currentUser.id) {
      throw StateError(
        'Submission author does not match the signed-in account.',
      );
    }

    final existing = await _client
        .from('experience_submissions')
        .select('id, author_id, moderation_status, updated_at')
        .eq('id', submission.id)
        .maybeSingle();

    final values = <String, dynamic>{
      'title': submission.title.trim(),
      'story': submission.story.trim(),
      'category': submission.category.name,
      'attribution': submission.attribution.name,
      'display_name': submission.attribution.name == 'named'
          ? submission.displayName?.trim()
          : null,
      'consent_to_publish': true,
      'consent_version': submission.consentVersion,
      'moderation_status': ExperienceModerationStatus.pending.name,
      'updated_at': submission.updatedAt.toUtc().toIso8601String(),
    };

    if (existing != null) {
      if (existing['author_id'] != currentUser.id) {
        throw StateError('This submission belongs to another account.');
      }

      final remoteStatus = existing['moderation_status'] as String?;
      final remoteUpdatedAt = DateTime.tryParse(
        existing['updated_at'] as String? ?? '',
      );

      // A retry after a successful upload must not reset an already
      // processed submission back to pending.
      if (remoteStatus != ExperienceModerationStatus.pending.name) {
        if (remoteUpdatedAt != null &&
            !submission.updatedAt.toUtc().isAfter(remoteUpdatedAt.toUtc())) {
          return;
        }

        throw StateError(
          'This story has already entered moderation and cannot be edited '
          'through this submission.',
        );
      }

      final updated = await _client
          .from('experience_submissions')
          .update(values)
          .eq('id', submission.id)
          .eq('author_id', currentUser.id)
          .select('id');

      if (updated.isEmpty) {
        throw StateError('The submission could not be updated.');
      }

      return;
    }

    await _client.from('experience_submissions').insert({
      'id': submission.id,
      'author_id': currentUser.id,
      ...values,
      'created_at': submission.createdAt.toUtc().toIso8601String(),
    });
  }
}
