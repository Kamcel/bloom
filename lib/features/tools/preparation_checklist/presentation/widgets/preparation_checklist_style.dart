import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_category.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Everything the UI needs to know about a category. Kept out of the data
/// layer so the enum stays free of UI.
extension PreparationChecklistCategoryUi on PreparationChecklistCategory {
  String get title {
    return switch (this) {
      PreparationChecklistCategory.birthPlanning => 'Birth planning',
      PreparationChecklistCategory.mothersBag => 'Your bag',
      PreparationChecklistCategory.babysBag => 'Baby’s bag',
      PreparationChecklistCategory.travelAndSupport => 'Travel and support',
      PreparationChecklistCategory.homePreparation => 'Home preparation',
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
