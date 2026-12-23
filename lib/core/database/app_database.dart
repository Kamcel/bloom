import 'package:flutter/foundation.dart' show debugPrint;

import 'dart:io';

import 'package:bloom/core/database/converters/date_only_convert.dart';
import 'package:bloom/core/database/data/daos/tools/baby_movement_dao.dart';
import 'package:bloom/core/database/data/daos/mood_dao.dart';
import 'package:bloom/core/database/data/daos/tools/contraction_session_dao.dart';
import 'package:bloom/core/database/data/daos/tools/movement_session_dao.dart';
import 'package:bloom/core/database/data/daos/support/calm_session_dao.dart';
import 'package:bloom/core/database/data/daos/support/experience_submission_dao.dart';
import 'package:bloom/core/database/data/daos/support/journal_dao.dart';
import 'package:bloom/core/database/data/daos/support/shared_experience_dao.dart';
import 'package:bloom/core/database/data/daos/tools/contraction_dao.dart';
import 'package:bloom/core/database/data/daos/tools/phr_record_dao.dart';
import 'package:bloom/core/database/data/daos/tools/preparation_checklist_dao.dart';
import 'package:bloom/core/database/data/daos/tools/safety_circle_dao.dart';
import 'package:bloom/core/database/data/daos/pregnancy_dao.dart';
import 'package:bloom/core/database/data/daos/settings_dao.dart';
import 'package:bloom/core/database/data/daos/user_profile_dao.dart';
import 'package:bloom/core/database/tables/app_settings_table.dart';
import 'package:bloom/core/database/tables/baby_movements_table.dart';
import 'package:bloom/core/database/tables/calm_sessions_table.dart';
import 'package:bloom/core/database/tables/contraction_sessions_table.dart';
import 'package:bloom/core/database/tables/contractions_table.dart';
import 'package:bloom/core/database/tables/experience_submissions_table.dart';
import 'package:bloom/core/database/tables/journal_entries_table.dart';
import 'package:bloom/core/database/tables/mood_entries_table.dart';
import 'package:bloom/core/database/tables/movement_sessions_table.dart';
import 'package:bloom/core/database/tables/phr_attachments_table.dart';
import 'package:bloom/core/database/tables/phr_records_table.dart';
import 'package:bloom/core/database/tables/pregnancy_table.dart';
import 'package:bloom/core/database/tables/preparation_checklist_progress_table.dart';
import 'package:bloom/core/database/tables/safety_circle_contacts_table.dart';
import 'package:bloom/core/database/tables/shared_experience_table.dart';
import 'package:bloom/core/database/tables/user_profiles_table.dart';
import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_status.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_sync_status.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/movement_session_status.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_intensity.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session_status.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    AppSettingsTable,
    PregnancyTable,
    JournalEntriesTable,
    MoodEntriesTable,
    ExperienceSubmissionsTable,
    SharedExperiencesTable,
    CalmSessionsTable,
    ContractionSessionsTable,
    ContractionsTable,
    BabyMovementsTable,
    MovementSessionsTable,
    PhrAttachmentsTable,
    PhrRecordsTable,
    SafetyCircleContactsTable,
    PreparationChecklistProgressTable,
    UserProfilesTable,
  ],
  daos: [
    SettingsDao,
    PregnancyDao,
    JournalDao,
    MoodDao,
    ExperienceSubmissionDao,
    SharedExperienceDao,
    CalmSessionDao,
    ContractionDao,
    ContractionSessionDao,
    BabyMovementDao,
    MovementSessionDao,
    PhrRecordDao,
    SafetyCircleDao,
    PreparationChecklistDao,
    UserProfileDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor, this.userId])
    : super(executor ?? _openConnection(userId));

  /// The account this database belongs to. Null while signed out.
  final String? userId;

  @override
  int get schemaVersion => 16;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // v1 -> v2: permanent pregnancy record.
      if (from < 2) {
        await m.createTable(pregnancyTable);
      }

      // v2 -> v3: journal entries.
      if (from < 3) {
        await m.createTable(journalEntriesTable);
      }

      // v3 -> v4: mood entries.
      if (from < 4) {
        await m.createTable(moodEntriesTable);
      }

      // v4 -> v5: shared experiences.
      if (from < 5) {
        await m.createTable(experienceSubmissionsTable);
        await m.createTable(sharedExperiencesTable);
      }

      // v5 -> v6: calm sessions.
      if (from < 6) {
        await m.createTable(calmSessionsTable);
      }

      // v6 -> v7: contraction tracking.
      if (from < 7) {
        await m.createTable(contractionSessionsTable);
        await m.createTable(contractionsTable);
      }

      // v7 -> v8: no schema changes.
      if (from < 8) {}

      // v8 -> v9: movement tracking.
      if (from < 9) {
        await m.createTable(movementSessionsTable);
        await m.createTable(babyMovementsTable);
      }

      // v9 -> v10: personal health records.
      if (from < 10) {
        await m.createTable(phrRecordsTable);
        await m.createTable(phrAttachmentsTable);
      }

      // v10 -> v11: Safety Circle contacts.
      if (from < 11) {
        await m.createTable(safetyCircleContactsTable);
      }

      // v11 -> v12: add the missing unique slot index.
      // Older databases create this index automatically when
      // the Safety Circle table is first created.
      if (from == 11) {
        final duplicates = await customSelect('''
              SELECT slot, COUNT(*) AS total
              FROM safety_circle_contacts_table
              GROUP BY slot
              HAVING COUNT(*) > 1
            ''').get();

        if (duplicates.isNotEmpty) {
          throw StateError(
            'Cannot create the Safety Circle unique slot index: '
            'duplicate slots exist. Existing contact data must be '
            'reviewed before migration.',
          );
        }

        await m.createIndex(safetyCircleSlotUnique);
      }
      if (from < 13) {
        await m.createTable(preparationChecklistProgressTable);
      }
      if (from < 14) {
        await m.createTable(userProfilesTable);
      }
      if (from < 15) {
        await m.addColumn(appSettingsTable, appSettingsTable.languageCode);
      }
      if (from < 16) {
        await m.addColumn(
          appSettingsTable,
          appSettingsTable.moodReminderEnabled,
        );
        await m.addColumn(appSettingsTable, appSettingsTable.moodReminderHour);
        await m.addColumn(
          appSettingsTable,
          appSettingsTable.moodReminderMinute,
        );
        await m.addColumn(
          appSettingsTable,
          appSettingsTable.weeklyReminderEnabled,
        );
        await m.addColumn(
          appSettingsTable,
          appSettingsTable.weeklyReminderWeekday,
        );
        await m.addColumn(
          appSettingsTable,
          appSettingsTable.weeklyReminderHour,
        );
        await m.addColumn(
          appSettingsTable,
          appSettingsTable.weeklyReminderMinute,
        );
        await m.addColumn(
          appSettingsTable,
          appSettingsTable.hideNotificationDetails,
        );
        await m.addColumn(appSettingsTable, appSettingsTable.appLockEnabled);
        await m.addColumn(appSettingsTable, appSettingsTable.biometricEnabled);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await _repairAttachmentPaths();
    },
  );

  /// iOS moves the app folder on updates, so saved full paths go stale.
  Future<void> _repairAttachmentPaths() async {
    try {
      final docs = (await getApplicationDocumentsDirectory()).path;
      await customStatement(
        'UPDATE phr_attachments_table '
        "SET local_path = ? || substr(local_path, instr(local_path, '/phr/')) "
        "WHERE instr(local_path, '/phr/') > 0",
        [docs],
      );
    } catch (error) {
      debugPrint('[Bloom][Database] attachment path repair failed: $error');
    }
  }
}

LazyDatabase _openConnection(String? userId) {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'bloom_${userId ?? 'guest'}.db'));

    if (userId != null && !await file.exists()) {
      // Data saved before accounts were separated goes to the first account
      // that signs in after the update.
      final legacy = p.join(dbFolder.path, 'bloom.db');
      if (await File(legacy).exists()) {
        for (final suffix in ['-wal', '-shm', '-journal', '']) {
          final part = File('$legacy$suffix');
          if (await part.exists()) await part.rename('${file.path}$suffix');
        }
      }

      // A new or restored database must not inherit old sync history.
      final syncState = File(p.join(dbFolder.path, 'sync_$userId.json'));
      if (await syncState.exists()) await syncState.delete();
    }

    return NativeDatabase(file);
  });
}
