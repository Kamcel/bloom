import 'package:freezed_annotation/freezed_annotation.dart';

part 'medical_source.freezed.dart';
part 'medical_source.g.dart';

/// Where a medical measurement or educational statement comes from.
@freezed
abstract class MedicalSource with _$MedicalSource {
  @JsonSerializable(checked: true)
  const factory MedicalSource({
    required String name,
    required String url,

    /// Organisation or publication, e.g. the publishing body.
    String? publisher,
    DateTime? publishedDate,
  }) = _MedicalSource;

  factory MedicalSource.fromJson(Map<String, dynamic> json) =>
      _$MedicalSourceFromJson(json);
}
