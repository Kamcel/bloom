import 'package:bloom/features/onboarding/data/models/onboarding_data.dart';
import 'package:bloom/features/profile/data/models/user_profile.dart';

class OnboardingProfileMapper {
  const OnboardingProfileMapper._();

  static UserProfile fromOnboarding({
    required String userId,
    required OnboardingData onboarding,
  }) {
    final name = onboarding.name?.trim();

    if (name == null || name.isEmpty) {
      throw ArgumentError('A valid name is required to create a user profile.');
    }

    return UserProfile(
      userId: userId,
      name: name,
      dateOfBirth: onboarding.dateOfBirth,
      country: onboarding.country,
      state: onboarding.state,
      city: onboarding.city,
    );
  }
}
