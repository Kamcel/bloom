import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/features/my_pregnancy/data/local/pregnancy_local_data_source_impl.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/onboarding/data/models/onboarding_data.dart';
import 'package:bloom/features/onboarding/data/storage/onboarding_storage.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_onboarding_repository.dart';

// All values are TEST FIXTURES.
OnboardingData _data({DateTime? estimated, bool withDueDate = true}) =>
    OnboardingData(
      name: 'Test Name',
      dateOfBirth: DateTime.utc(1995, 1, 1),
      country: 'Testland',
      state: 'Test State',
      city: 'Test City',
      datingMethod: DatingMethod.lastMenstrualPeriod,
      lastMenstrualPeriod: DateTime.utc(2026, 1, 5),
      cyclesRegular: true,
      cycleLengthDays: 28,
      estimatedDueDate: withDueDate
          ? (estimated ?? DateTime.utc(2026, 10, 12))
          : null,
      pregnancyWeek: 20,
      pregnancyDay: 3,
      isFirstPregnancy: true,
    );

void main() {
  late AppDatabase db;
  late OnboardingStorage onboarding;
  late PregnancyLocalDataSourceImpl source;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    onboarding = OnboardingStorage(db.settingsDao);
    source = PregnancyLocalDataSourceImpl(
      pregnancyDao: db.pregnancyDao,
      onboardingStorage: onboarding,
    );
  });
  tearDown(() => db.close());

  Future<void> completeOnboardingWith(OnboardingData data) async {
    await onboarding.saveProgress(data: data, currentStep: 3);
    await onboarding.completeOnboarding();
  }

  test('does nothing while onboarding is incomplete', () async {
    await onboarding.saveProgress(data: _data(), currentStep: 2);

    expect(await source.initializeFromOnboarding(), isNull);
    expect(await source.getPregnancy(), isNull);
  });

  test('creates a record when due date is unknown', () async {
    await completeOnboardingWith(
      _data(withDueDate: false).copyWith(
        datingMethod: DatingMethod.unknown,
        lastMenstrualPeriod: null,
        cyclesRegular: null,
        cycleLengthDays: null,
      ),
    );
    final progress = await onboarding.loadProgress();
    expect(progress?.data.datingMethod, DatingMethod.unknown);

    final record = await source.initializeFromOnboarding();
    final row = await db.pregnancyDao.getPregnancy();
    expect(row?.datingMethod, DatingMethod.unknown);

    expect(record, isNull);
    expect(record?.datingMethod, DatingMethod.unknown);
    expect(record?.effectiveDueDate, isNull);
    expect(await source.getPregnancy(), isNotNull);

    await completeOnboardingWith(_data());
    expect(await source.initializeFromOnboarding(), isNotNull);
  });

  test('copies pregnancy facts from completed onboarding', () async {
    await completeOnboardingWith(_data());

    final record = await source.initializeFromOnboarding();

    expect(record?.datingMethod, DatingMethod.lastMenstrualPeriod);
    expect(record?.lastMenstrualPeriod, DateTime.utc(2026, 1, 5));
    expect(record?.cyclesRegular, true);
    expect(record?.cycleLengthDays, 28);
    expect(record?.estimatedDueDate, DateTime.utc(2026, 10, 12));
    expect(record?.isFirstPregnancy, true);
    expect(record?.effectiveDueDate, DateTime.utc(2026, 10, 12));
  });

  test('is idempotent and never overwrites an existing record', () async {
    await completeOnboardingWith(_data());
    await source.initializeFromOnboarding();

    await completeOnboardingWith(_data(estimated: DateTime.utc(2027, 3, 3)));
    final again = await source.initializeFromOnboarding();

    expect(again?.estimatedDueDate, DateTime.utc(2026, 10, 12));
  });

  test('the record survives clearing onboarding progress', () async {
    await completeOnboardingWith(_data());
    await source.initializeFromOnboarding();

    await onboarding.clearProgress();

    expect(
      (await source.getPregnancy())?.estimatedDueDate,
      DateTime.utc(2026, 10, 12),
    );
    expect(await source.initializeFromOnboarding(), isNotNull);
  });

  test('stores local date-times as calendar dates', () async {
    await completeOnboardingWith(
      _data(estimated: DateTime(2026, 10, 12, 15, 30)),
    );

    final record = await source.initializeFromOnboarding();

    expect(record?.estimatedDueDate, DateTime.utc(2026, 10, 12));
  });

  test(
    'updatePregnancy persists changes and a clinician date takes priority',
    () async {
      await completeOnboardingWith(_data());
      final record = (await source.initializeFromOnboarding())!;

      await source.updatePregnancy(
        record.copyWith(providerConfirmedDueDate: DateTime.utc(2026, 10, 20)),
      );

      final saved = await source.getPregnancy();
      expect(saved?.providerConfirmedDueDate, DateTime.utc(2026, 10, 20));
      expect(saved?.estimatedDueDate, DateTime.utc(2026, 10, 12));
      expect(saved?.effectiveDueDate, DateTime.utc(2026, 10, 20));
    },
  );

  test('updatePregnancy throws when no record exists', () async {
    expect(
      () => source.updatePregnancy(
        PregnancyRecord(estimatedDueDate: DateTime.utc(2026, 10, 12)),
      ),
      throwsStateError,
    );
  });

  test('watchPregnancy emits the record after transfer', () async {
    final emitted = source.watchPregnancy().take(2).toList();
    await completeOnboardingWith(_data());
    await source.initializeFromOnboarding();

    final values = await emitted;
    expect(values.first, isNull);
    expect(values.last?.isFirstPregnancy, true);
  });
}
