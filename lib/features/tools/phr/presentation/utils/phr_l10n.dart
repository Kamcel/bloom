import 'package:bloom/l10n/app_localizations.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';
import 'package:flutter/widgets.dart';

extension PhrL10n on BuildContext {
  AppLocalizations get phrL10n => AppLocalizations.of(this)!;
}

extension PhrRecordGroupL10n on PhrRecordGroup {
  String localizedTitle(BuildContext context) {
    final l10n = context.phrL10n;
    return switch (this) {
      PhrRecordGroup.prescriptions => l10n.phrGroupPrescriptions,
      PhrRecordGroup.scans => l10n.phrGroupScans,
      PhrRecordGroup.testResults => l10n.phrGroupTestResults,
      PhrRecordGroup.other => l10n.phrGroupOther,
    };
  }

  String localizedSubtitle(BuildContext context) {
    final l10n = context.phrL10n;
    return switch (this) {
      PhrRecordGroup.prescriptions => l10n.phrGroupPrescriptionsSubtitle,
      PhrRecordGroup.scans => l10n.phrGroupScansSubtitle,
      PhrRecordGroup.testResults => l10n.phrGroupTestResultsSubtitle,
      PhrRecordGroup.other => l10n.phrGroupOtherSubtitle,
    };
  }
}

extension PhrRecordCategoryL10n on PhrRecordCategory {
  String localizedLabel(BuildContext context) {
    final l10n = context.phrL10n;
    return switch (this) {
      PhrRecordCategory.ultrasound => l10n.phrCategoryUltrasound,
      PhrRecordCategory.laboratoryResult => l10n.phrCategoryLabResult,
      PhrRecordCategory.antenatalRecord => l10n.phrCategoryAntenatal,
      PhrRecordCategory.prescription => l10n.phrCategoryPrescription,
      PhrRecordCategory.medicalReport => l10n.phrCategoryMedicalReport,
      PhrRecordCategory.vaccination => l10n.phrCategoryVaccination,
      PhrRecordCategory.other => l10n.phrCategoryOther,
    };
  }

  String localizedDefaultTitle(BuildContext context) {
    final l10n = context.phrL10n;
    return switch (this) {
      PhrRecordCategory.ultrasound => l10n.phrDefaultUltrasoundTitle,
      PhrRecordCategory.laboratoryResult => l10n.phrDefaultLabTitle,
      PhrRecordCategory.antenatalRecord => l10n.phrDefaultAntenatalTitle,
      PhrRecordCategory.prescription => l10n.phrDefaultPrescriptionTitle,
      PhrRecordCategory.medicalReport => l10n.phrDefaultMedicalReportTitle,
      PhrRecordCategory.vaccination => l10n.phrDefaultVaccinationTitle,
      PhrRecordCategory.other => l10n.phrDefaultOtherTitle,
    };
  }
}
