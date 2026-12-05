import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_status.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_sync_status.dart';
import 'package:bloom/features/support/features/shared_experience/data/repository/experience_submission_repository.dart';
import 'package:bloom/features/support/features/shared_experience/data/local/experience_submission_local_data_source.dart';

class ExperienceSubmissionRepositoryImplementation
    implements ExperienceSubmissionRepository {
  const ExperienceSubmissionRepositoryImplementation({
    required ExperienceSubmissionLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final ExperienceSubmissionLocalDataSource _localDataSource;

  @override
  Future<void> saveDraft(ExperienceSubmission submission) {
    final draft = submission.copyWith(
      moderationStatus: ExperienceModerationStatus.draft,
      syncStatus: ExperienceSyncStatus.localOnly,
      consentToPublish: false,
      consentVersion: null,
    );

    return _localDataSource.insertSubmission(draft);
  }

  @override
  Future<void> submitForReview(ExperienceSubmission submission) {
    if (!submission.consentToPublish) {
      throw ArgumentError('Explicit publication consent is required.');
    }

    if (submission.title.trim().isEmpty || submission.story.trim().isEmpty) {
      throw ArgumentError('A submission must have a title and story.');
    }

    if (submission.attribution == ExperienceAttribution.named &&
        (submission.displayName == null ||
            submission.displayName!.trim().isEmpty)) {
      throw ArgumentError('A display name is required for named attribution.');
    }

    if (submission.consentVersion == null ||
        submission.consentVersion!.trim().isEmpty) {
      throw ArgumentError('A consent version must be recorded.');
    }

    final submitted = submission.copyWith(
      moderationStatus: ExperienceModerationStatus.pending,
      syncStatus: ExperienceSyncStatus.pending,
      updatedAt: DateTime.now(),
    );

    return _localDataSource.insertSubmission(submitted);
  }

  @override
  Future<ExperienceSubmission?> getSubmissionById(String id) {
    return _localDataSource.getSubmissionById(id);
  }

  @override
  Future<List<ExperienceSubmission>> getAllSubmissions() {
    return _localDataSource.getAllSubmissions();
  }

  @override
  Stream<List<ExperienceSubmission>> watchAllSubmissions() {
    return _localDataSource.watchAllSubmissions();
  }

  @override
  Future<List<ExperienceSubmission>> getReadyForSync() {
    return _localDataSource.getReadyForSync();
  }

  @override
  Future<bool> updateSubmission(ExperienceSubmission submission) {
    final updated = submission.copyWith(updatedAt: DateTime.now());

    return _localDataSource.updateSubmission(updated);
  }

  @override
  Future<bool> updateSyncStatus(String id, ExperienceSyncStatus status) {
    return _localDataSource.updateSyncStatus(id, status);
  }

  @override
  Future<bool> deleteSubmission(String id) {
    return _localDataSource.deleteSubmission(id);
  }
}
