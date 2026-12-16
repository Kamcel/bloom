import 'package:bloom/features/onboarding/data/models/onboarding_data.dart';
import 'package:bloom/features/onboarding/data/storage/onboarding_storage.dart';

class OnboardingRepository {
  const OnboardingRepository(this._storage);
  final OnboardingStorage _storage;

  Future<void> saveProgress({required OnboardingData data, required int currentStep}) =>
      _storage.saveProgress(data: data, currentStep: currentStep);

  Future<({OnboardingData data, int currentStep})?> loadProgress() =>
      _storage.loadProgress();

  Future<void> completeOnboarding({required OnboardingData data}) =>
      _storage.completeOnboarding(data: data);

  Future<void> clearProgress() => _storage.clearProgress();

  Future<bool> isOnboardingCompleted() => _storage.isOnboardingComplete();
}
