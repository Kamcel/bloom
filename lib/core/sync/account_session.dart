import 'dart:async';

import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/services/app_lock_service.dart';
import 'package:bloom/core/services/app_security_state.dart';
import 'package:bloom/core/services/local_reminder_service.dart';
import 'package:bloom/core/sync/support_sync_service.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Follows the signed-in account: its reminders, its lock and its sync.
class AccountSession {
  AppDatabase? _db;
  StreamSubscription<Object?>? _changes;
  Timer? _debounce;
  bool _syncing = false;
  bool _syncAgain = false;

  Future<void> open(AppDatabase db) async {
    final switched = _db != null && _db!.userId != db.userId;
    _db = db;

    await _changes?.cancel();
    _changes = null;

    try {
      // Reminders belong to an account, so never carry them across.
      if (switched || db.userId == null) await _restoreAccount(db);

      if (db.userId == null) return;

      _changes = db
          .tableUpdates(
            TableUpdateQuery.onAllTables([
              db.journalEntriesTable,
              db.moodEntriesTable,
              db.calmSessionsTable,
              db.experienceSubmissionsTable,
            ]),
          )
          .listen((_) => syncSoon());

      await syncNow();
    } catch (error) {
      debugPrint('[Bloom][Account] $error');
    }
  }

  void syncSoon() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 3), () => unawaited(syncNow()));
  }

  Future<void> syncNow() async {
    final db = _db;
    final userId = db?.userId;
    if (db == null || userId == null) return;

    if (_syncing) {
      _syncAgain = true;
      return;
    }

    _syncing = true;

    try {
      await SupportSyncService(Supabase.instance.client, db, userId).sync();
    } catch (error) {
      // Offline or the server is unavailable: the next trigger retries.
      debugPrint('[Bloom][Sync] $error');
    } finally {
      _syncing = false;

      if (_syncAgain) {
        _syncAgain = false;
        syncSoon();
      }
    }
  }

  Future<void> _restoreAccount(AppDatabase db) async {
    final reminders = LocalReminderService.instance;
    await reminders.cancelAll();

    if (db.userId == null) {
      AppSecurityState.instance.update(appLock: false, biometric: false);
      return;
    }

    final settings = await db.settingsDao.getSettings();
    final appLock =
        (settings?.appLockEnabled ?? false) &&
        await AppLockService.instance.hasPin;

    AppSecurityState.instance.update(
      appLock: appLock,
      biometric: appLock && (settings?.biometricEnabled ?? false),
    );

    if (settings == null) return;

    await reminders.scheduleMoodReminder(
      enabled: settings.moodReminderEnabled,
      hour: settings.moodReminderHour,
      minute: settings.moodReminderMinute,
      privateNotification: settings.hideNotificationDetails,
    );
    await reminders.scheduleWeeklyReminder(
      enabled: settings.weeklyReminderEnabled,
      weekday: settings.weeklyReminderWeekday,
      hour: settings.weeklyReminderHour,
      minute: settings.weeklyReminderMinute,
      privateNotification: settings.hideNotificationDetails,
    );
  }

  void dispose() {
    _debounce?.cancel();
    _changes?.cancel();
  }
}
