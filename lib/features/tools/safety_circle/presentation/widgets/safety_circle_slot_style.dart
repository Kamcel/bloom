import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:bloom/features/tools/safety_circle/presentation/utils/care_circle_l10n.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

extension SafetyCircleSlotX on SafetyCircleSlot {
  bool get isHospital => this == SafetyCircleSlot.hospitalMaternityClinic;
  bool get requiresPhone => !isHospital;
  bool get hasAddress => this == SafetyCircleSlot.gpDoctor || isHospital;

  String label(BuildContext context) {
    final l10n = context.careL10n;
    return switch (this) {
      SafetyCircleSlot.partner => l10n.careCirclePartner,
      SafetyCircleSlot.gpDoctor => l10n.careCircleDoctor,
      SafetyCircleSlot.hospitalMaternityClinic => l10n.careCircleHospital,
      SafetyCircleSlot.friend => l10n.careCircleFriend,
      SafetyCircleSlot.trustedPerson => l10n.careCircleTrustedPerson,
    };
  }

  String nameLabel(BuildContext context) {
    final l10n = context.careL10n;
    return switch (this) {
      SafetyCircleSlot.hospitalMaternityClinic => l10n.careCircleHospitalName,
      SafetyCircleSlot.gpDoctor => l10n.careCircleDoctorName,
      _ => l10n.careCircleName,
    };
  }

  String addLabel(BuildContext context) {
    final l10n = context.careL10n;
    return switch (this) {
      SafetyCircleSlot.partner => l10n.careCircleAddPartner,
      SafetyCircleSlot.gpDoctor => l10n.careCircleAddDoctor,
      SafetyCircleSlot.hospitalMaternityClinic => l10n.careCircleFindHospital,
      SafetyCircleSlot.friend => l10n.careCircleAddFriend,
      SafetyCircleSlot.trustedPerson => l10n.careCircleAddTrustedPerson,
    };
  }

  String whyItHelps(BuildContext context) {
    final l10n = context.careL10n;
    return switch (this) {
      SafetyCircleSlot.partner => l10n.careCirclePartnerHelp,
      SafetyCircleSlot.gpDoctor => l10n.careCircleDoctorHelp,
      SafetyCircleSlot.hospitalMaternityClinic => l10n.careCircleHospitalHelp,
      SafetyCircleSlot.friend => l10n.careCircleFriendHelp,
      SafetyCircleSlot.trustedPerson => l10n.careCircleTrustedHelp,
    };
  }

  IconData get icon => switch (this) {
    SafetyCircleSlot.partner => PhosphorIconsRegular.heart,
    SafetyCircleSlot.gpDoctor => PhosphorIconsRegular.stethoscope,
    SafetyCircleSlot.hospitalMaternityClinic => PhosphorIconsRegular.firstAid,
    SafetyCircleSlot.friend => PhosphorIconsRegular.usersThree,
    SafetyCircleSlot.trustedPerson => PhosphorIconsRegular.shieldCheck,
  };

  Color accent(BuildContext context) => switch (this) {
    SafetyCircleSlot.partner => AppColor.mutedRose,
    SafetyCircleSlot.gpDoctor => AppColor.deepLavender,
    SafetyCircleSlot.hospitalMaternityClinic => context.colors.success,
    SafetyCircleSlot.friend => context.colors.secondary,
    SafetyCircleSlot.trustedPerson => AppColor.primaryDeep,
  };

  Color tint(BuildContext context) => accent(context).withValues(alpha: 0.08);

  Color outline(BuildContext context) => accent(context).withValues(alpha: 0.2);
}
