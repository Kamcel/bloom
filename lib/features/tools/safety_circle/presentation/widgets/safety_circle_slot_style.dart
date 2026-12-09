import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Everything the UI needs to know about a slot, kept out of the data layer.
extension SafetyCircleSlotX on SafetyCircleSlot {
  bool get isHospital => this == SafetyCircleSlot.hospitalMaternityClinic;

  /// Hospitals found through search may have no phone listed, so only the
  /// person slots require one.
  bool get requiresPhone => !isHospital;

  /// Shows the optional address field for the GP slot.
  bool get hasAddress => this == SafetyCircleSlot.gpDoctor || isHospital;

  String get label {
    return switch (this) {
      SafetyCircleSlot.partner => 'Partner',
      SafetyCircleSlot.gpDoctor => 'GP / Doctor',
      SafetyCircleSlot.hospitalMaternityClinic => 'Hospital / Maternity Clinic',
      SafetyCircleSlot.friend => 'Friend',
      SafetyCircleSlot.trustedPerson => 'Trusted Person',
    };
  }

  String get nameLabel {
    return switch (this) {
      SafetyCircleSlot.hospitalMaternityClinic => 'Hospital or clinic name',
      SafetyCircleSlot.gpDoctor => 'Doctor or clinic name',
      _ => 'Name',
    };
  }

  /// Short button text for an empty slot.
  String get addLabel {
    return switch (this) {
      SafetyCircleSlot.partner => 'Add partner',
      SafetyCircleSlot.gpDoctor => 'Add GP or doctor',
      SafetyCircleSlot.hospitalMaternityClinic => 'Find a hospital',
      SafetyCircleSlot.friend => 'Add friend',
      SafetyCircleSlot.trustedPerson => 'Add trusted person',
    };
  }

  /// Why adding this person or place can help. Shown on empty slots.
  String get whyItHelps {
    return switch (this) {
      SafetyCircleSlot.partner =>
        'Someone close who can be there quickly if you need them.',
      SafetyCircleSlot.gpDoctor =>
        'Keep your doctor’s number handy for questions about you or your baby.',
      SafetyCircleSlot.hospitalMaternityClinic => 'Save the place you plan to go to. Its details stay on your phone, even without internet.',
      SafetyCircleSlot.friend => 'A friend you can talk to or ask for a lift.',
      SafetyCircleSlot.trustedPerson => 'Anyone else you feel comfortable turning to, like a relative or neighbour.',
    };
  }

  IconData get icon {
    return switch (this) {
      SafetyCircleSlot.partner => PhosphorIconsRegular.heart,
      SafetyCircleSlot.gpDoctor => PhosphorIconsRegular.stethoscope,
      SafetyCircleSlot.hospitalMaternityClinic => PhosphorIconsRegular.firstAid,
      SafetyCircleSlot.friend => PhosphorIconsRegular.usersThree,
      SafetyCircleSlot.trustedPerson => PhosphorIconsRegular.shieldCheck,
    };
  }

  Color accent(BuildContext context) {
    return switch (this) {
      SafetyCircleSlot.partner => AppColor.mutedRose,
      SafetyCircleSlot.gpDoctor => AppColor.deepLavender,
      SafetyCircleSlot.hospitalMaternityClinic => context.colors.success,
      SafetyCircleSlot.friend => context.colors.secondary,
      SafetyCircleSlot.trustedPerson => AppColor.primaryDeep,
    };
  }

  Color tint(BuildContext context) => accent(context).withValues(alpha: 0.08);

  Color outline(BuildContext context) => accent(context).withValues(alpha: 0.2);
}
