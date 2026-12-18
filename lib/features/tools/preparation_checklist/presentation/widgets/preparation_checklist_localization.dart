import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';
import 'package:bloom/l10n/app_localizations.dart';

extension PreparationChecklistItemLocalization on PreparationChecklistItem {
  String localizedTitle(AppLocalizations l10n) {
    return switch (id) {
      'birth_plan_discussion' => l10n.checklistBirthPlanTitle,
      'birth_companion' => l10n.checklistBirthCompanionTitle,
      'maternity_records' => l10n.checklistMaternityRecordsTitle,
      'facility_requirements' => l10n.checklistFacilityTitle,
      'mothers_clothing' => l10n.checklistMothersClothesTitle,
      'mothers_toiletries' => l10n.checklistToiletriesTitle,
      'maternity_pads' => l10n.checklistMaternityPadsTitle,
      'phone_charger' => l10n.checklistPhoneTitle,
      'baby_clothes' => l10n.checklistBabyClothesTitle,
      'baby_nappies' => l10n.checklistNappiesTitle,
      'baby_blanket' => l10n.checklistBlanketTitle,
      'transport_plan' => l10n.checklistTransportTitle,
      'emergency_contacts' => l10n.checklistContactsTitle,
      'support_arrangements' => l10n.checklistHomeSupportTitle,
      'baby_sleep_space' => l10n.checklistSleepSpaceTitle,
      'baby_laundry' => l10n.checklistBabyLaundryTitle,
      _ => title,
    };
  }

  String localizedDescription(AppLocalizations l10n) {
    return switch (id) {
      'birth_plan_discussion' => l10n.checklistBirthPlanDescription,
      'birth_companion' => l10n.checklistBirthCompanionDescription,
      'maternity_records' => l10n.checklistMaternityRecordsDescription,
      'facility_requirements' => l10n.checklistFacilityDescription,
      'mothers_clothing' => l10n.checklistMothersClothesDescription,
      'mothers_toiletries' => l10n.checklistToiletriesDescription,
      'maternity_pads' => l10n.checklistMaternityPadsDescription,
      'phone_charger' => l10n.checklistPhoneDescription,
      'baby_clothes' => l10n.checklistBabyClothesDescription,
      'baby_nappies' => l10n.checklistNappiesDescription,
      'baby_blanket' => l10n.checklistBlanketDescription,
      'transport_plan' => l10n.checklistTransportDescription,
      'emergency_contacts' => l10n.checklistContactsDescription,
      'support_arrangements' => l10n.checklistHomeSupportDescription,
      'baby_sleep_space' => l10n.checklistSleepSpaceDescription,
      'baby_laundry' => l10n.checklistBabyLaundryDescription,
      _ => description,
    };
  }

  String? localizedTiming(AppLocalizations l10n) {
    return switch (id) {
      'birth_plan_discussion' => l10n.checklistTimingAntenatal,
      'birth_companion' => l10n.checklistTimingBeforeFinalMonth,
      'maternity_records' => l10n.checklistTimingBeforeDueDate,
      'facility_requirements' => l10n.checklistTimingFewWeeks,
      'mothers_clothing' => l10n.checklistTimingFourToSixWeeks,
      'mothers_toiletries' => l10n.checklistTimingFourToSixWeeks,
      'maternity_pads' => l10n.checklistTimingBeforeDueDate,
      'phone_charger' => l10n.checklistTimingBeforeDueDate,
      'baby_clothes' => l10n.checklistTimingFourToSixWeeks,
      'baby_nappies' => l10n.checklistTimingBeforeDueDate,
      'baby_blanket' => l10n.checklistTimingBeforeDueDate,
      'transport_plan' => l10n.checklistTimingBeforeFinalMonth,
      'emergency_contacts' => l10n.checklistTimingBeforeFinalMonth,
      'support_arrangements' => l10n.checklistTimingBeforeDueDate,
      'baby_sleep_space' => l10n.checklistTimingBeforeBabyArrives,
      'baby_laundry' => l10n.checklistTimingBeforeBabyArrives,
      _ => suggestedTiming,
    };
  }
}
