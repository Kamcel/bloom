import 'dart:io';

import 'package:bloom/core/database/converters/date_only_convert.dart';
import 'package:bloom/core/database/data/daos/mood_dao.dart';
import 'package:bloom/core/database/data/daos/support/journal_dao.dart';
import 'package:bloom/core/database/tables/app_settings_table.dart';
import 'package:bloom/core/database/tables/journal_entries_table.dart';
import 'package:bloom/core/database/tables/mood_entries_table.dart';
import 'package:bloom/core/database/tables/pregnancy_table.dart';
import 'package:bloom/core/database/data/daos/pregnancy_dao.dart';
import 'package:bloom/core/database/data/daos/settings_dao.dart';
import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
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
  ],
  daos: [SettingsDao, PregnancyDao, JournalDao, MoodDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // v1 -> v2: add the permanent pregnancy record. Existing tables and
      // rows (settings, saved onboarding answers) are left untouched.
      if (from < 2) {
        await m.createTable(pregnancyTable);
      }
      //v2->v3: add journal entries
      if (from < 3) {
        await m.createTable(journalEntriesTable);
      }
      //v3->v4: add journal entries
      if (from < 4) {
        await m.createTable(moodEntriesTable);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'bloom.db'));
    return NativeDatabase(file);
  });
}
