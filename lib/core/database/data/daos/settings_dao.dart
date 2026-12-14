import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/app_settings_table.dart';
import 'package:bloom/core/models/app_language.dart';
import 'package:drift/drift.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [AppSettingsTable])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  static const int _defaultRowId = 1;

  Future<AppSettingsTableData?> getSettings() {
    return (select(
      appSettingsTable,
    )..where((tbl) => tbl.id.equals(_defaultRowId))).getSingleOrNull();
  }

  Future<void> _save(AppSettingsTableCompanion values) async {
    final existing = await getSettings();

    if (existing == null) {
      await into(appSettingsTable).insert(
        AppSettingsTableCompanion.insert(id: const Value(_defaultRowId))
            .copyWith(
              themeMode: values.themeMode,
              languageCode: values.languageCode,
              onboardingCompleted: values.onboardingCompleted,
              currentStep: values.currentStep,
              partialData: values.partialData,
              moodReminderEnabled: values.moodReminderEnabled,
              moodReminderHour: values.moodReminderHour,
              moodReminderMinute: values.moodReminderMinute,
              weeklyReminderEnabled: values.weeklyReminderEnabled,
              weeklyReminderWeekday: values.weeklyReminderWeekday,
              weeklyReminderHour: values.weeklyReminderHour,
              weeklyReminderMinute: values.weeklyReminderMinute,
              hideNotificationDetails: values.hideNotificationDetails,
              appLockEnabled: values.appLockEnabled,
              biometricEnabled: values.biometricEnabled,
            ),
      );
      return;
    }

    await (update(
      appSettingsTable,
    )..where((tbl) => tbl.id.equals(_defaultRowId))).write(values);
  }

  Future<void> upsertThemeMode(String themeMode) async {
    await _save(AppSettingsTableCompanion(themeMode: Value(themeMode)));
  }

  Future<void> upsertLanguage(AppLanguage language) async {
    await _save(AppSettingsTableCompanion(languageCode: Value(language.code)));
  }

  Future<AppLanguage> getLanguage() async {
    final settings = await getSettings();
    return AppLanguage.fromCode(settings?.languageCode);
  }

  Future<void> saveOnboardingProgress({
    required String partialData,
    required int currentStep,
  }) async {
    await _save(
      AppSettingsTableCompanion(
        partialData: Value(partialData),
        currentStep: Value(currentStep),
      ),
    );
  }

  Future<void> markOnboardingCompleted() async {
    await _save(
      const AppSettingsTableCompanion(
        onboardingCompleted: Value(true),
        currentStep: Value(0),
      ),
    );
  }

  Future<void> clearOnboardingProgress() async {
    await _save(
      const AppSettingsTableCompanion(
        partialData: Value(null),
        currentStep: Value(0),
        onboardingCompleted: Value(false),
      ),
    );
  }

  Future<void> saveReminderSettings({
    required bool moodEnabled,
    required int moodHour,
    required int moodMinute,
    required bool weeklyEnabled,
    required int weeklyWeekday,
    required int weeklyHour,
    required int weeklyMinute,
    required bool hideNotificationDetails,
  }) async {
    await _save(
      AppSettingsTableCompanion(
        moodReminderEnabled: Value(moodEnabled),
        moodReminderHour: Value(moodHour),
        moodReminderMinute: Value(moodMinute),
        weeklyReminderEnabled: Value(weeklyEnabled),
        weeklyReminderWeekday: Value(weeklyWeekday),
        weeklyReminderHour: Value(weeklyHour),
        weeklyReminderMinute: Value(weeklyMinute),
        hideNotificationDetails: Value(hideNotificationDetails),
      ),
    );
  }

  Future<void> saveSecuritySettings({
    required bool appLockEnabled,
    required bool biometricEnabled,
  }) async {
    await _save(
      AppSettingsTableCompanion(
        appLockEnabled: Value(appLockEnabled),
        biometricEnabled: Value(biometricEnabled),
      ),
    );
  }
}
