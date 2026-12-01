import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/data/daos/pregnancy_dao.dart';
import 'package:bloom/features/my_pregnancy/data/local/pregnancy_local_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/onboarding/data/models/onboarding_data.dart';
import 'package:bloom/features/onboarding/data/storage/onboarding_storage.dart';
import 'package:drift/drift.dart';

class PregnancyLocalDataSourceImpl implements PregnancyLocalDataSource {
  const PregnancyLocalDataSourceImpl({
    required PregnancyDao pregnancyDao,
    required OnboardingStorage onboardingStorage,
  }) : _dao = pregnancyDao,
       _onboarding = onboardingStorage;

  final PregnancyDao _dao;
  final OnboardingStorage _onboarding;

  @override
  Future<PregnancyRecord?> getPregnancy() async {
    final row = await _dao.getPregnancy();
    return row == null ? null : _toRecord(row);
  }

  @override
  Stream<PregnancyRecord?> watchPregnancy() {
    return _dao.watchPregnancy().map(
      (row) => row == null ? null : _toRecord(row),
    );
  }

  @override
  Future<PregnancyRecord?> initializeFromOnboarding() async {
    // 1. The permanent record always wins.
    final existing = await _dao.getPregnancy();
    if (existing != null) return _toRecord(existing);

    // 2. Only completed onboarding counts, never half-answered progress.
    if (!await _onboarding.isOnboardingComplete()) return null;

    // 3. Saved answers must exist and be readable. Unreadable data is
    //    treated as unavailable rather than crashing the caller.
    final OnboardingData data;
    try {
      final progress = await _onboarding.loadProgress();
      if (progress == null) return null;
      data = progress.data;
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }

    // 4. A missing due date is valid (e.g. DatingMethod.unknown). The
    //    record is created anyway; the due date can be added later.
    await _dao.insertIfAbsent(_toCompanion(_fromOnboarding(data)));
    return getPregnancy();
  }

  @override
  Future<void> updatePregnancy(PregnancyRecord record) async {
    final updated = await _dao.updatePregnancy(_toCompanion(record));
    if (!updated) {
      throw StateError(
        'No pregnancy record to update. Call initializeFromOnboarding first.',
      );
    }
  }
}

// ---- Mapping: only pregnancy facts cross over; name, date of birth and
// ---- location stay with onboarding/account; week and day are derived.

DateTime? _dateOnly(DateTime? d) =>
    d == null ? null : DateTime.utc(d.year, d.month, d.day);

PregnancyRecord _fromOnboarding(OnboardingData d) => PregnancyRecord(
  datingMethod: d.datingMethod,
  lastMenstrualPeriod: _dateOnly(d.lastMenstrualPeriod),
  cyclesRegular: d.cyclesRegular,
  cycleLengthDays: d.cycleLengthDays,
  conceptionDate: _dateOnly(d.conceptionDate),
  ivfTransferDate: _dateOnly(d.ivfTransferDate),
  ivfEmbryoAgeDays: d.ivfEmbryoAgeDays,
  ultrasoundDate: _dateOnly(d.ultrasoundDate),
  ultrasoundGestationalWeeks: d.ultrasoundGestationalWeeks,
  ultrasoundGestationalDays: d.ultrasoundGestationalDays,
  knownDueDate: _dateOnly(d.knownDueDate),
  providerConfirmedDueDate: _dateOnly(d.providerConfirmedDueDate),
  estimatedDueDate: _dateOnly(d.estimatedDueDate),
  isFirstPregnancy: d.isFirstPregnancy,
);

PregnancyRecord _toRecord(PregnancyTableData r) => PregnancyRecord(
  datingMethod: r.datingMethod,
  lastMenstrualPeriod: r.lastMenstrualPeriod,
  cyclesRegular: r.cyclesRegular,
  cycleLengthDays: r.cycleLengthDays,
  conceptionDate: r.conceptionDate,
  ivfTransferDate: r.ivfTransferDate,
  ivfEmbryoAgeDays: r.ivfEmbryoAgeDays,
  ultrasoundDate: r.ultrasoundDate,
  ultrasoundGestationalWeeks: r.ultrasoundGestationalWeeks,
  ultrasoundGestationalDays: r.ultrasoundGestationalDays,
  knownDueDate: r.knownDueDate,
  providerConfirmedDueDate: r.providerConfirmedDueDate,
  estimatedDueDate: r.estimatedDueDate,
  isFirstPregnancy: r.isFirstPregnancy,
);

PregnancyTableCompanion _toCompanion(PregnancyRecord r) =>
    PregnancyTableCompanion(
      datingMethod: Value(r.datingMethod),
      lastMenstrualPeriod: Value(_dateOnly(r.lastMenstrualPeriod)),
      cyclesRegular: Value(r.cyclesRegular),
      cycleLengthDays: Value(r.cycleLengthDays),
      conceptionDate: Value(_dateOnly(r.conceptionDate)),
      ivfTransferDate: Value(_dateOnly(r.ivfTransferDate)),
      ivfEmbryoAgeDays: Value(r.ivfEmbryoAgeDays),
      ultrasoundDate: Value(_dateOnly(r.ultrasoundDate)),
      ultrasoundGestationalWeeks: Value(r.ultrasoundGestationalWeeks),
      ultrasoundGestationalDays: Value(r.ultrasoundGestationalDays),
      knownDueDate: Value(_dateOnly(r.knownDueDate)),
      providerConfirmedDueDate: Value(_dateOnly(r.providerConfirmedDueDate)),
      estimatedDueDate: Value(_dateOnly(r.estimatedDueDate)),
      isFirstPregnancy: Value(r.isFirstPregnancy),
    );
