import 'package:freezed_annotation/freezed_annotation.dart';

import 'contraction.dart';
import 'contraction_session_status.dart';

part 'contraction_session.freezed.dart';

@freezed
abstract class ContractionSession with _$ContractionSession {
  const ContractionSession._();

  const factory ContractionSession({
    required String id,
    required DateTime startedAt,
    DateTime? endedAt,
    @Default(ContractionSessionStatus.active)
    ContractionSessionStatus status,
    @Default([]) List<Contraction> contractions,
  }) = _ContractionSession;

  List<Contraction> get completedContractions {
    return contractions
        .where((contraction) => contraction.isCompleted)
        .toList()
      ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
  }

  int get contractionCount => completedContractions.length;

  Duration? get averageDuration {
    final completed = completedContractions;

    if (completed.isEmpty) return null;

    final totalSeconds = completed.fold<int>(
      0,
      (total, contraction) =>
          total + contraction.duration!.inSeconds,
    );

    return Duration(
      seconds: totalSeconds ~/ completed.length,
    );
  }

  Duration? get averageInterval {
    final completed = completedContractions;

    if (completed.length < 2) return null;

    var totalSeconds = 0;

    for (var i = 1; i < completed.length; i++) {
      totalSeconds += completed[i]
          .intervalFrom(completed[i - 1])!
          .inSeconds;
    }

    return Duration(
      seconds: totalSeconds ~/ (completed.length - 1),
    );
  }

  bool get isActive =>
      status == ContractionSessionStatus.active;
}