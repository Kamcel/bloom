import 'package:freezed_annotation/freezed_annotation.dart';

import 'safety_circle_slot.dart';

part 'safety_circle_contact.freezed.dart';

/// A locally stored person or hospital in a mother's Safety Circle.
///
/// For the hospital slot, [address], [town], [lga], and [isOpen24Hours]
/// can store the selected maternity facility's details. No clinical status
/// or emergency response is inferred from this record.
@freezed
abstract class SafetyCircleContact with _$SafetyCircleContact {
  const factory SafetyCircleContact({
    required String id,
    required SafetyCircleSlot slot,
    required String name,
    String? phoneNumber,
    String? address,
    String? town,
    String? lga,
    @Default(false) bool isOpen24Hours,
    @Default(false) bool isHidden,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SafetyCircleContact;
}
