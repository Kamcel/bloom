import 'package:drift/drift.dart';

class AppSettingsTable extends Table {
  IntColumn get id => integer()();

  TextColumn get themeMode => text().withDefault(const Constant('system'))();

  TextColumn get languageCode => text().withDefault(const Constant('en'))();

  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();

  IntColumn get currentStep => integer().withDefault(const Constant(0))();

  TextColumn get partialData => text().nullable()();

  // Daily mood reminder.
  BoolColumn get moodReminderEnabled =>
      boolean().withDefault(const Constant(false))();

  IntColumn get moodReminderHour => integer().withDefault(const Constant(20))();

  IntColumn get moodReminderMinute =>
      integer().withDefault(const Constant(0))();

  // Weekly pregnancy reminder.
  BoolColumn get weeklyReminderEnabled =>
      boolean().withDefault(const Constant(false))();

  IntColumn get weeklyReminderWeekday =>
      integer().withDefault(const Constant(1))();

  IntColumn get weeklyReminderHour =>
      integer().withDefault(const Constant(10))();

  IntColumn get weeklyReminderMinute =>
      integer().withDefault(const Constant(0))();

  // Notification privacy.
  BoolColumn get hideNotificationDetails =>
      boolean().withDefault(const Constant(true))();

  // App lock.
  BoolColumn get appLockEnabled =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get biometricEnabled =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
