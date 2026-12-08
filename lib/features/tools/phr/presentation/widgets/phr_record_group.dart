import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:flutter/material.dart';

import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The four cards on "My Medical Records".
///
/// The data layer has 7 [PhrRecordCategory] values; the UI shows 4 groups.
/// "Other Records" folds antenatal, medical report, vaccination and other.
enum PhrRecordGroup {
  prescriptions(
    title: 'Prescriptions',
    subtitle: 'Doctor notes and medicine plans',
    icon: PhosphorIconsRegular.fileText,
    defaultCategory: PhrRecordCategory.prescription,
    categories: [PhrRecordCategory.prescription],
  ),
  scans(
    title: 'Scans',
    subtitle: 'Ultrasound images and reports',
    icon: PhosphorIconsRegular.scan,
    defaultCategory: PhrRecordCategory.ultrasound,
    categories: [PhrRecordCategory.ultrasound],
  ),
  testResults(
    title: 'Test Results',
    subtitle: 'Bloodwork and laboratory reports',
    icon: PhosphorIconsRegular.flask,
    defaultCategory: PhrRecordCategory.laboratoryResult,
    categories: [PhrRecordCategory.laboratoryResult],
  ),
  other(
    title: 'Other Records',
    subtitle: 'Referral letters and additional documents',
    icon: PhosphorIconsRegular.folderSimple,
    defaultCategory: PhrRecordCategory.other,
    categories: [
      PhrRecordCategory.other,
      PhrRecordCategory.antenatalRecord,
      PhrRecordCategory.medicalReport,
      PhrRecordCategory.vaccination,
    ],
  );

  const PhrRecordGroup({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.defaultCategory,
    required this.categories,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  /// Category assigned when a record is created from this group.
  final PhrRecordCategory defaultCategory;

  /// Every category that belongs to this group.
  final List<PhrRecordCategory> categories;

  /// Accent colour for the group's icon, buttons and dashed borders.
  Color accent(BuildContext context) {
    return switch (this) {
      PhrRecordGroup.prescriptions => AppColor.mutedRose,
      PhrRecordGroup.scans => AppColor.deepLavender,
      PhrRecordGroup.testResults => context.colors.success,
      // Ochre from the current screens. Off-palette: swap for a palette
      // token once one is approved.
      PhrRecordGroup.other => const Color(0xFFB8893B),
    };
  }

  /// Soft card fill.
  Color tint(BuildContext context) => accent(context).withValues(alpha: 0.07);

  /// Soft card border.
  Color outline(BuildContext context) =>
      accent(context).withValues(alpha: 0.18);

  static PhrRecordGroup forCategory(PhrRecordCategory category) {
    return PhrRecordGroup.values.firstWhere(
      (group) => group.categories.contains(category),
    );
  }
}

extension PhrRecordCategoryX on PhrRecordCategory {
  String get label {
    return switch (this) {
      PhrRecordCategory.ultrasound => 'Ultrasound',
      PhrRecordCategory.laboratoryResult => 'Lab result',
      PhrRecordCategory.antenatalRecord => 'Antenatal record',
      PhrRecordCategory.prescription => 'Prescription',
      PhrRecordCategory.medicalReport => 'Medical report',
      PhrRecordCategory.vaccination => 'Vaccination',
      PhrRecordCategory.other => 'Other',
    };
  }

  /// Pre-filled title on the record form.
  String get defaultTitle {
    return switch (this) {
      PhrRecordCategory.ultrasound => 'Ultrasound Scan',
      PhrRecordCategory.laboratoryResult => 'Lab Test Report',
      PhrRecordCategory.antenatalRecord => 'Antenatal Record',
      PhrRecordCategory.prescription => 'Prescription',
      PhrRecordCategory.medicalReport => 'Medical Report',
      PhrRecordCategory.vaccination => 'Vaccination Record',
      PhrRecordCategory.other => 'Medical Record',
    };
  }
}

extension PhrRecordListX on Iterable<PhrRecord> {
  /// Records in [group], newest record date first.
  List<PhrRecord> inGroup(PhrRecordGroup group) {
    return where((record) => group.categories.contains(record.category))
        .toList()
      ..sort((a, b) => b.recordDate.compareTo(a.recordDate));
  }
}
