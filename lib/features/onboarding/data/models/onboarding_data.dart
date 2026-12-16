import 'package:bloom/core/models/dating_method.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_data.freezed.dart';
part 'onboarding_data.g.dart';

@freezed
abstract class OnboardingData with _$OnboardingData {
  const OnboardingData._();

  const factory OnboardingData({
    String? name,
    // Retained for compatibility/future use; not collected or required in MVP.
    DateTime? dateOfBirth,
    String? country,
    String? state,
    String? city,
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
    int? pregnancyWeek,
    int? pregnancyDay,
    // V2: retained in the model; not collected in MVP.
    bool? isFirstPregnancy,
  }) = _OnboardingData;

  factory OnboardingData.fromJson(Map<String, dynamic> json) =>
      _$OnboardingDataFromJson(json);

  bool get isPersonalInfoValid {
    final hasValidName = name?.trim().isNotEmpty ?? false;
    final hasValidCountry = country?.trim().isNotEmpty ?? false;
    final hasValidState = state?.trim().isNotEmpty ?? false;
    final hasValidCity = city?.trim().isNotEmpty ?? false;

    // DOB is deliberately not part of MVP validation.
    return hasValidName && hasValidCountry && hasValidState && hasValidCity;
  }
}
