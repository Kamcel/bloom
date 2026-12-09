import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/models/dating_result.dart';
import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';

/// Maps the persisted pregnancy dating answers to the shared EDD utilities.
///
/// This deliberately uses [PregnancyRecord] instead of introducing a second
/// due-date model. The record created from onboarding remains the source of
/// truth for the calculator until the mother explicitly saves an update.
class DueDateCalculatorService {
  const DueDateCalculatorService._();

  static DatingResult? calculate(
    PregnancyRecord record, {
    DateTime? now,
  }) {
    switch (record.datingMethod) {
      case DatingMethod.lastMenstrualPeriod:
        final lmp = record.lastMenstrualPeriod;
        final regular = record.cyclesRegular;
        if (lmp == null || regular == null) return null;
        return eddFromLastPeriod(
          lastPeriod: lmp,
          cyclesRegular: regular,
          cycleLengthDays: record.cycleLengthDays,
          now: now,
        );

      case DatingMethod.conceptionDate:
        final date = record.conceptionDate;
        if (date == null) return null;
        return eddFromConception(date, now: now);

      case DatingMethod.ivfTransfer:
        final transferDate = record.ivfTransferDate;
        final embryoAgeDays = record.ivfEmbryoAgeDays;
        if (transferDate == null || embryoAgeDays == null) return null;
        return eddFromIvfTransfer(
          transferDate: transferDate,
          embryoAgeDays: embryoAgeDays,
          now: now,
        );

      case DatingMethod.ultrasound:
        final scanDate = record.ultrasoundDate;
        final weeks = record.ultrasoundGestationalWeeks;
        if (scanDate == null || weeks == null) return null;
        return eddFromUltrasound(
          scanDate: scanDate,
          gestationalWeeks: weeks,
          gestationalDays: record.ultrasoundGestationalDays ?? 0,
          now: now,
        );

      case DatingMethod.knownDueDate:
        final date = record.knownDueDate;
        if (date == null) return null;
        return DatingResult(
          edd: dateOnly(date),
          method: DatingMethod.knownDueDate,
          confidence: DatingConfidence.low,
          note: 'This date was provided by you and has not been confirmed by a healthcare professional.',
        );

      case DatingMethod.providerConfirmed:
        final date = record.providerConfirmedDueDate;
        if (date == null) return null;
        return providerConfirmedEdd(date);

      case DatingMethod.unknown:
      case null:
        return null;
    }
  }

  /// Validates the active dating method and returns a user-facing message.
  /// A null result means the record is valid; `unknown` is a valid state with
  /// no EDD, so mothers are not blocked if they do not know their dates.
  static String? validate(PregnancyRecord record, {DateTime? now}) {
    final method = record.datingMethod;
    if (method == null) return 'Please select how your pregnancy is dated.';
    if (method == DatingMethod.unknown) return null;

    switch (method) {
      case DatingMethod.lastMenstrualPeriod:
        if (record.lastMenstrualPeriod == null) {
          return 'Please enter the first day of your last menstrual period.';
        }
        if (record.cyclesRegular == null) {
          return 'Please tell us whether your menstrual cycles are regular.';
        }
        if (record.cyclesRegular == true &&
            record.cycleLengthDays != null &&
            (record.cycleLengthDays! < 21 || record.cycleLengthDays! > 35)) {
          return 'Please enter a cycle length between 21 and 35 days.';
        }
        break;
      case DatingMethod.conceptionDate:
        if (record.conceptionDate == null) {
          return 'Please enter your conception date.';
        }
        break;
      case DatingMethod.ivfTransfer:
        if (record.ivfTransferDate == null) {
          return 'Please enter your embryo transfer date.';
        }
        if (![3, 5, 6].contains(record.ivfEmbryoAgeDays)) {
          return 'Embryo age must be 3, 5 or 6 days.';
        }
        break;
      case DatingMethod.ultrasound:
        if (record.ultrasoundDate == null) {
          return 'Please enter your ultrasound date.';
        }
        if (record.ultrasoundGestationalWeeks == null) {
          return 'Please enter the gestational weeks from your scan.';
        }
        final days = record.ultrasoundGestationalDays ?? 0;
        if (days < 0 || days > 6) {
          return 'Gestational days must be between 0 and 6.';
        }
        break;
      case DatingMethod.knownDueDate:
        if (record.knownDueDate == null) {
          return 'Please enter your estimated due date.';
        }
        break;
      case DatingMethod.providerConfirmed:
        if (record.providerConfirmedDueDate == null) {
          return 'Please enter the due date confirmed by your healthcare professional.';
        }
        break;
      case DatingMethod.unknown:
        return null;
    }

    try {
      if (calculate(record, now: now) == null) {
        return 'We could not calculate your estimated due date. Please check your information.';
      }
    } on ArgumentError {
      return 'Please check your pregnancy dating information.';
    }
    return null;
  }

  /// Normalizes the saved record so the active due-date provenance wins.
  ///
  /// Other method-specific answers are retained so a mother can switch back
  /// to a previous method without re-entering every answer. Competing due-date
  /// values are cleared because PregnancyRecord.effectiveDueDate gives
  /// clinician-confirmed dates priority over calculated dates, then known EDD.
  static PregnancyRecord prepareForSave(
    PregnancyRecord draft, {
    DateTime? now,
  }) {
    final method = draft.datingMethod;
    final result = calculate(draft, now: now);

    switch (method) {
      case DatingMethod.providerConfirmed:
        return draft.copyWith(
          estimatedDueDate: null,
          providerConfirmedDueDate: dateOnly(draft.providerConfirmedDueDate!),
        );
      case DatingMethod.knownDueDate:
        return draft.copyWith(
          estimatedDueDate: null,
          providerConfirmedDueDate: null,
          knownDueDate: dateOnly(draft.knownDueDate!),
        );
      case DatingMethod.lastMenstrualPeriod:
      case DatingMethod.conceptionDate:
      case DatingMethod.ivfTransfer:
      case DatingMethod.ultrasound:
        return draft.copyWith(
          estimatedDueDate: result?.edd,
          providerConfirmedDueDate: null,
        );
      case DatingMethod.unknown:
      case null:
        return draft.copyWith(
          estimatedDueDate: null,
          knownDueDate: null,
          providerConfirmedDueDate: null,
        );
    }
  }
}
