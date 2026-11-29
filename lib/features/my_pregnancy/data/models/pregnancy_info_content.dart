import 'package:bloom/features/my_pregnancy/data/models/medical_source.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pregnancy_info_content.freezed.dart';
part 'pregnancy_info_content.g.dart';

/// A reusable educational block (title + text + the sources behind it).
@freezed
abstract class PregnancyInfoContent with _$PregnancyInfoContent {
  @JsonSerializable(checked: true, explicitToJson: true)
  const factory PregnancyInfoContent({
    required String title,
    required String description,
    required List<MedicalSource> sources,
  }) = _PregnancyInfoContent;

  factory PregnancyInfoContent.fromJson(Map<String, dynamic> json) =>
      _$PregnancyInfoContentFromJson(json);
}
