// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'experience_submission_dao.dart';

// ignore_for_file: type=lint
mixin _$ExperienceSubmissionDaoMixin on DatabaseAccessor<AppDatabase> {
  $ExperienceSubmissionsTableTable get experienceSubmissionsTable =>
      attachedDatabase.experienceSubmissionsTable;
  ExperienceSubmissionDaoManager get managers =>
      ExperienceSubmissionDaoManager(this);
}

class ExperienceSubmissionDaoManager {
  final _$ExperienceSubmissionDaoMixin _db;
  ExperienceSubmissionDaoManager(this._db);
  $$ExperienceSubmissionsTableTableTableManager
  get experienceSubmissionsTable =>
      $$ExperienceSubmissionsTableTableTableManager(
        _db.attachedDatabase,
        _db.experienceSubmissionsTable,
      );
}
