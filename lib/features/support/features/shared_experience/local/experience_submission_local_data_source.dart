
import 'package:bloom/core/database/data/daos/experience_submission_dao.dart';
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/features/support/features/shared_experiences/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experiences/data/models/experience_status.dart';

import 'package:drift/drift.dart';

abstract interface class ExperienceSubmissionLocalDataSource {
  Future<void> insertSubmission(ExperienceSubmission submission);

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

class ExperienceSubmissionLocalDataSourceImpl
    implements ExperienceSubmissionLocalDataSource {
  ExperienceSubmissionLocalDataSourceImpl(this._dao);

  final ExperienceSubmissionDao _dao;

  @override
  Future<void> insertSubmission(ExperienceSubmission submission) {
    return _dao.insertSubmission(_toCompanion(submission));
  }

  @override
  Future<ExperienceSubmission?> getSubmissionById(String id) async {
    final result = await _dao.getById(id);

    return result == null ? null : _toModel(result);
  }

  @override
  Future<List<ExperienceSubmission>> getAllSubmissions() async {
    final results = await _dao.getAll();

    return results.map(_toModel).toList();
  }

  @override
  Stream<List<ExperienceSubmission>> watchAllSubmissions() {
    return _dao.watchAll().map(
      (results) => results.map(_toModel).toList(),
    );
  }

  @override
  Future<List<ExperienceSubmission>> getReadyForSync() async {
    final results = await _dao.getReadyForSync();

    return results.map(_toModel).toList();
  }

  @override
  Future<bool> updateSubmission(ExperienceSubmission submission) {
    return _dao.updateSubmission(
      id: submission.id,
      submission: _toCompanion(submission),
    );
  }

  @override
  Future<bool> updateSyncStatus(
    String id,
    ExperienceSyncStatus status,
  ) {
    return _dao.updateSyncStatus(id: id, status: status);
  }

  @override
  Future<bool> deleteSubmission(String id) {
    return _dao.deleteById(id);
  }

  ExperienceSubmissionsTableCompanion _toCompanion(
    ExperienceSubmission submission,
  ) {
    return ExperienceSubmissionsTableCompanion.insert(
      id: submission.id,
      authorId: Value(submission.authorId),
      title: submission.title,
      story: submission.story,
      category: submission.category,
      attribution: Value(submission.attribution),
      displayName: Value(submission.displayName),
      consentToPublish: Value(submission.consentToPublish),
      consentVersion: Value(submission.consentVersion),
      createdAt: submission.createdAt,
      updatedAt: submission.updatedAt,
      moderationStatus: Value(submission.moderationStatus),
      syncStatus: Value(submission.syncStatus),
      moderationFeedback: Value(submission.moderationFeedback),
    );
  }

  ExperienceSubmission _toModel(
    ExperienceSubmissionsTableData data,
  ) {
    return ExperienceSubmission(
      id: data.id,
      authorId: data.authorId,
      title: data.title,
      story: data.story,
      category: data.category,
      attribution: data.attribution,
      displayName: data.displayName,
      consentToPublish: data.consentToPublish,
      consentVersion: data.consentVersion,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
      moderationStatus: data.moderationStatus,
      syncStatus: data.syncStatus,
      moderationFeedback: data.moderationFeedback,
    );
  }
}
