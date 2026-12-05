
import 'dart:async';

import 'package:bloom/features/support/features/shared_experiences/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experiences/data/repository/experience_submission_repository.dart';
import 'package:bloom/features/support/features/shared_experiences/presentation/provider/shared_experience_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'experience_submission_controller.g.dart';

@riverpod
class ExperienceSubmissionController
    extends _$ExperienceSubmissionController {
  @override
  FutureOr<void> build() {}

  ExperienceSubmissionRepository get _repository =>
      ref.read(experienceSubmissionRepositoryProvider);

  /// Saves a mother's story locally as a draft.
  Future<void> saveDraft(ExperienceSubmission submission) async {
    state = const AsyncLoading();

    try {
      await _repository.saveDraft(submission);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  /// Submits a story for moderation.
  Future<void> submitForReview(
    ExperienceSubmission submission,
  ) async {
    state = const AsyncLoading();

    try {
      await _repository.submitForReview(submission);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  /// Updates an existing submission.
  Future<void> updateSubmission(
    ExperienceSubmission submission,
  ) async {
    state = const AsyncLoading();

    try {
      await _repository.updateSubmission(submission);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  /// Deletes a locally saved submission.
  Future<void> deleteSubmission(String id) async {
    state = const AsyncLoading();

    try {
      await _repository.deleteSubmission(id);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }
}
