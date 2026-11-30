import 'package:bloom/core/database/app_database.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart' hide isNull;

void main() {
  test(
    'upgrading v1 -> v2 keeps existing data and adds the pregnancy table',
    () async {
      // Build a database exactly as schema version 1 left it.
      final db = AppDatabase(
        NativeDatabase.memory(
          setup: (raw) {
            raw.execute(
              'CREATE TABLE app_settings_table ('
              'id INTEGER NOT NULL, '
              "theme_mode TEXT NOT NULL DEFAULT 'system', "
              'onboarding_completed INTEGER NOT NULL DEFAULT 0, '
              'current_step INTEGER NOT NULL DEFAULT 0, '
              'partial_data TEXT NULL, '
              'PRIMARY KEY (id))',
            );
            raw.execute(
              'INSERT INTO app_settings_table '
              '(id, theme_mode, onboarding_completed, current_step, partial_data) '
              "VALUES (1, 'dark', 1, 0, '{\"name\":\"Test\"}')",
            );
            raw.execute('PRAGMA user_version = 1');
          },
        ),
      );
      addTearDown(db.close);

      // Old data survived.
      final settings = await db.settingsDao.getSettings();
      expect(settings?.themeMode, 'dark');
      expect(settings?.onboardingCompleted, true);
      expect(settings?.partialData, '{"name":"Test"}');

      // New table exists and is usable.
      expect(await db.pregnancyDao.getPregnancy(), isNull);
      final inserted = await db.pregnancyDao.insertIfAbsent(
        PregnancyTableCompanion(
          estimatedDueDate: Value(DateTime.utc(2026, 10, 12)),
        ),
      );
      expect(inserted, isTrue);
    },
  );
}
