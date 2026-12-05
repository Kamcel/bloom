import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/experience_submissions_table.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_status.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_sync_status.dart';

import 'package:drift/drift.dart';

part 'experience_submission_dao.g.dart';

@DriftAccessor(tables: [ExperienceSubmissionsTable])
class ExperienceSubmissionDao extends DatabaseAccessor<AppDatabase>
    with _$ExperienceSubmissionDaoMixin {
  ExperienceSubmissionDao(super.db);

  Future<void> insertSubmission(
    ExperienceSubmissionsTableCompanion submission,
  ) {
    return into(experienceSubmissionsTable).insert(submission);
  }

  Future<ExperienceSubmissionsTableData?> getById(String id) {
    return (select(
      experienceSubmissionsTable,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<List<ExperienceSubmissionsTableData>> getAll() {
    return (select(
      experienceSubmissionsTable,
    )..orderBy([(tbl) => OrderingTerm.desc(tbl.updatedAt)])).get();
  }

  Stream<List<ExperienceSubmissionsTableData>> watchAll() {
    return (select(
      experienceSubmissionsTable,
    )..orderBy([(tbl) => OrderingTerm.desc(tbl.updatedAt)])).watch();
  }

  /// Retrieves consented submissions that need uploading or retrying.
  Future<List<ExperienceSubmissionsTableData>> getReadyForSync() {
    return (select(experienceSubmissionsTable)..where(
          (tbl) =>
              tbl.consentToPublish.equals(true) &
              tbl.moderationStatus.equals(
                ExperienceModerationStatus.pending.name,
              ) &
              tbl.syncStatus.isIn([
                ExperienceSyncStatus.pending.name,
                ExperienceSyncStatus.failed.name,
              ]),
        ))
        .get();
  }

  Future<bool> updateSubmission({
    required String id,
    required ExperienceSubmissionsTableCompanion submission,
  }) async {
    final rows =
        await (update(
          experienceSubmissionsTable,
        )..where((tbl) => tbl.id.equals(id))).write(
          submission.copyWith(
            id: const Value.absent(),
            createdAt: const Value.absent(),
          ),
        );

    return rows > 0;
  }

  Future<bool> updateSyncStatus({
    required String id,
    required ExperienceSyncStatus status,
  }) async {
    final rows =
        await (update(
          experienceSubmissionsTable,
        )..where((tbl) => tbl.id.equals(id))).write(
          ExperienceSubmissionsTableCompanion(
            syncStatus: Value(status),
            updatedAt: Value(DateTime.now()),
          ),
        );

    return rows > 0;
  }

  Future<bool> deleteById(String id) async {
    final rows = await (delete(
      experienceSubmissionsTable,
    )..where((tbl) => tbl.id.equals(id))).go();

    return rows > 0;
  }
}
