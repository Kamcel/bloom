import 'package:freezed_annotation/freezed_annotation.dart';

import 'contraction_intensity.dart';

part 'contraction.freezed.dart';

@freezed
abstract class Contraction with _$Contraction {
  const Contraction._();

  const factory Contraction({
    required String id,
    required String sessionId,
    required DateTime startedAt,
    DateTime? endedAt,
    ContractionIntensity? intensity,
    String? note,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Contraction;

  /// Duration of a completed contraction.
  Duration? get duration {
    final end = endedAt;

    if (end == null) return null;

    return end.difference(startedAt);
  }

  /// Time between this contraction and the previous one.
  Duration? intervalFrom(Contraction? previous) {
    if (previous == null) return null;

    return startedAt.difference(previous.startedAt);
  }

  bool get isCompleted => endedAt != null;
}