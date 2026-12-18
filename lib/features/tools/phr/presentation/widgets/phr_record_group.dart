import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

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
  final PhrRecordCategory defaultCategory;
  final List<PhrRecordCategory> categories;

  Color accent(BuildContext context) {
    return switch (this) {
      PhrRecordGroup.prescriptions => AppColor.mutedRose,
      PhrRecordGroup.scans => AppColor.deepLavender,
      PhrRecordGroup.testResults => context.colors.success,
      PhrRecordGroup.other => const Color(0xFFB8893B),
    };
  }

  Color tint(BuildContext context) => accent(context).withValues(alpha: 0.07);

  Color outline(BuildContext context) =>
      accent(context).withValues(alpha: 0.18);

  static PhrRecordGroup forCategory(PhrRecordCategory category) {
    return PhrRecordGroup.values.firstWhere(
      (group) => group.categories.contains(category),
    );
  }
}

extension PhrRecordListX on Iterable<PhrRecord> {
  List<PhrRecord> inGroup(PhrRecordGroup group) {
    return where((record) => group.categories.contains(record.category))
        .toList()
      ..sort((a, b) => b.recordDate.compareTo(a.recordDate));
  }
}
