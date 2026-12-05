
import 'dart:async';

import 'package:bloom/features/support/features/shared_experiences/data/models/shared_experience.dart';
import 'package:bloom/features/support/features/shared_experiences/data/repository/shared_experience_repository.dart';
import 'package:bloom/features/support/features/shared_experiences/presentation/provider/shared_experience_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shared_experience_controller.g.dart';

@riverpod
class SharedExperienceController extends _$SharedExperienceController {
  @override
  FutureOr<void> build() {}

  SharedExperienceRepository get _repository =>
      ref.read(sharedExperienceRepositoryProvider);

  /// Caches one approved experience locally.
  Future<void> cacheExperience(SharedExperience experience) async {
    state = const AsyncLoading();

    try {
      await _repository.cacheExperience(experience);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  /// Caches multiple approved experiences locally.
  Future<void> cacheExperiences(
    List<SharedExperience> experiences,
  ) async {
    state = const AsyncLoading();

    try {
      await _repository.cacheExperiences(experiences);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  /// Removes a cached experience.
  Future<void> deleteExperience(String id) async {
    state = const AsyncLoading();

    try {
      await _repository.deleteExperience(id);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }
}
