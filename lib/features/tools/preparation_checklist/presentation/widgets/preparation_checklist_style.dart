import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_category.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

extension PreparationChecklistCategoryUi on PreparationChecklistCategory {
  String localizedTitle(AppLocalizations l10n) {
    return switch (this) {
      PreparationChecklistCategory.birthPlanning =>
        l10n.checklistCategoryBirthPlanning,
      PreparationChecklistCategory.mothersBag =>
        l10n.checklistCategoryMothersBag,
      PreparationChecklistCategory.babysBag => l10n.checklistCategoryBabyBag,
      PreparationChecklistCategory.travelAndSupport =>
        l10n.checklistCategoryTravel,
      PreparationChecklistCategory.homePreparation =>
        l10n.checklistCategoryHome,
    };
  }

  IconData get icon {
    return switch (this) {
      PreparationChecklistCategory.birthPlanning =>
        PhosphorIconsRegular.clipboardText,
      PreparationChecklistCategory.mothersBag => PhosphorIconsRegular.handbag,
      PreparationChecklistCategory.babysBag => PhosphorIconsRegular.baby,
      PreparationChecklistCategory.travelAndSupport =>
        PhosphorIconsRegular.carSimple,
      PreparationChecklistCategory.homePreparation =>
        PhosphorIconsRegular.houseLine,
    };
  }

  Color accent(BuildContext context) {
    return switch (this) {
      PreparationChecklistCategory.birthPlanning => AppColor.deepLavender,
      PreparationChecklistCategory.mothersBag => AppColor.mutedRose,
      PreparationChecklistCategory.babysBag => context.colors.success,
      PreparationChecklistCategory.travelAndSupport => context.colors.secondary,
      PreparationChecklistCategory.homePreparation => AppColor.primaryDeep,
    };
  }
}
