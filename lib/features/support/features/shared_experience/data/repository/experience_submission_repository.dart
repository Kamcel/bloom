
import 'package:bloom/features/support/features/shared_experiences/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experiences/data/models/experience_status.dart';

abstract interface class ExperienceSubmissionRepository {
  Future<void> saveDraft(ExperienceSubmission submission);

  Future<void> submitForReview(ExperienceSubmission submission);

  Future<ExperienceSubmission?> getSubmissionById(String id);

  Future<List<ExperienceSubmission>> getAllSubmissions();

  Stream<List<ExperienceSubmission>> watchAllSubmissions();

  Future<List<ExperienceSubmission>> getReadyForSync();

  Future<bool> updateSubmission(ExperienceSubmission submission);

  Future<bool> updateSyncStatus(
    String id,
    ExperienceSyncStatus status,
  );

  Future<bool> deleteSubmission(String id);
}
