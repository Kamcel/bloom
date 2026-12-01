import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pregnancy_state.freezed.dart';

@freezed
abstract class PregnancyState with _$PregnancyState {
  const factory PregnancyState.initial() = Initial;
  const factory PregnancyState.loading() = Loading;
  const factory PregnancyState.success({required PregnancyRecord record}) =
      Success;
  const factory PregnancyState.empty() = Empty;
  const factory PregnancyState.error({required String message}) = Error;
}
