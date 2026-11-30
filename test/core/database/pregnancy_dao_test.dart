import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/models/dating_method.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart' hide isNull;

// All dates are TEST FIXTURES.
PregnancyTableCompanion _entry({DateTime? estimated, bool? first}) =>
    PregnancyTableCompanion(
      datingMethod: const Value(DatingMethod.lastMenstrualPeriod),
      lastMenstrualPeriod: Value(DateTime.utc(2026, 1, 5)),
      cyclesRegular: const Value(true),
      cycleLengthDays: const Value(28),
      estimatedDueDate: Value(estimated ?? DateTime.utc(2026, 10, 12)),
      isFirstPregnancy: Value(first),
    );

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('schema is at version 2', () {
    expect(db.schemaVersion, 2);
  });

  test('returns null before anything is stored', () async {
    // ignore: deprecated_member_use
    expect(await db.pregnancyDao.getPregnancy(), isNull);
  });

  test('insertIfAbsent writes once and never overwrites', () async {
    expect(await db.pregnancyDao.insertIfAbsent(_entry()), isTrue);

    final second = _entry(estimated: DateTime.utc(2027, 1, 1));
    expect(await db.pregnancyDao.insertIfAbsent(second), isFalse);

    final row = await db.pregnancyDao.getPregnancy();
    expect(row?.estimatedDueDate, DateTime.utc(2026, 10, 12));
    expect(row?.datingMethod, DatingMethod.lastMenstrualPeriod);
  });

  test('dates are stored as yyyy-MM-dd text', () async {
    await db.pregnancyDao.insertIfAbsent(_entry());
    final raw = await db
        .customSelect('SELECT last_menstrual_period AS d FROM pregnancy_table')
        .getSingle();
    expect(raw.read<String>('d'), '2026-01-05');
  });

  test(
    'updatePregnancy changes given fields, keeps absent ones, clears nulls',
    () async {
      await db.pregnancyDao.insertIfAbsent(_entry(first: true));

      final ok = await db.pregnancyDao.updatePregnancy(
        PregnancyTableCompanion(
          providerConfirmedDueDate: Value(DateTime.utc(2026, 10, 20)),
          cycleLengthDays: const Value(null),
        ),
      );
      expect(ok, isTrue);

      final row = await db.pregnancyDao.getPregnancy();
      expect(row?.providerConfirmedDueDate, DateTime.utc(2026, 10, 20));
      expect(row?.cycleLengthDays, isNull); // cleared
      expect(row?.isFirstPregnancy, true); // untouched
      expect(row?.estimatedDueDate, DateTime.utc(2026, 10, 12)); // untouched
    },
  );

  test('updatePregnancy returns false when there is no row', () async {
    final ok = await db.pregnancyDao.updatePregnancy(
      const PregnancyTableCompanion(cycleLengthDays: Value(30)),
    );
    expect(ok, isFalse);
  });

  test('watchPregnancy emits null, then the row once it exists', () async {
    final emitted = db.pregnancyDao.watchPregnancy().take(2).toList();
    await db.pregnancyDao.insertIfAbsent(_entry());

    final values = await emitted;
    expect(values.first, isNull);
    expect(values.last?.cyclesRegular, true);
  });
}
