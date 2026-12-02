import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pregnancy_week_content_state.freezed.dart';

@freezed
abstract class PregnancyWeekContentState
    with _$PregnancyWeekContentState {
  const factory PregnancyWeekContentState.initial() = Initial;

  const factory PregnancyWeekContentState.loading() = Loading;

  const factory PregnancyWeekContentState.success({
    required List<PregnancyWeekData> weeks,
  }) = Success;

  const factory PregnancyWeekContentState.empty() = Empty;

  const factory PregnancyWeekContentState.error({
    required String message,
  }) = Error;
}