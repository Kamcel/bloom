import 'package:bloom/core/models/dating_method.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pregnancy_record.freezed.dart';

/// The user's own pregnancy facts, as owned by My Pregnancy.
/// Week and day are not stored: derive them from [effectiveDueDate].
@freezed
abstract class PregnancyRecord with _$PregnancyRecord {
  const PregnancyRecord._();

  const factory PregnancyRecord({
    DatingMethod? datingMethod,
    DateTime? lastMenstrualPeriod,
    bool? cyclesRegular,
    int? cycleLengthDays,
    DateTime? conceptionDate,
    DateTime? ivfTransferDate,
    int? ivfEmbryoAgeDays,
    DateTime? ultrasoundDate,
    int? ultrasoundGestationalWeeks,
    int? ultrasoundGestationalDays,
    DateTime? knownDueDate,
    DateTime? providerConfirmedDueDate,
    DateTime? estimatedDueDate,
    bool? isFirstPregnancy,
  }) = _PregnancyRecord;

  /// Clinician-confirmed beats calculated, which beats user-supplied.
  DateTime? get effectiveDueDate =>
      providerConfirmedDueDate ?? estimatedDueDate ?? knownDueDate;
}
