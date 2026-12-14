import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/onboarding/data/models/onboarding_data.dart';
import 'package:bloom/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:bloom/features/profile/data/mappers/onboarding_profile_mapper.dart';
import 'package:bloom/features/profile/data/models/user_profile.dart';
import 'package:bloom/features/profile/data/repository/user_profile_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'user_profile_providers.g.dart';

@riverpod
UserProfileRepository userProfileRepository(Ref ref) {
  final database = ref.watch(appDatabaseProvider);

  return UserProfileRepository(database.userProfileDao);
}

/// Ensures a local profile exists before Home or Profile watches it.
///
/// On first use, onboarding data takes priority. Supabase Auth metadata
/// provides a fallback for users without local onboarding progress.
@riverpod
Stream<UserProfile?> userProfile(Ref ref, String userId) async* {
  final repository = ref.watch(userProfileRepositoryProvider);

  final existing = await repository.getProfile(userId);

  if (existing == null || existing.name.trim().isEmpty) {
    final currentUser = Supabase.instance.client.auth.currentUser;

    final metadata = currentUser?.id == userId
        ? currentUser?.userMetadata ?? <String, dynamic>{}
        : <String, dynamic>{};

    OnboardingData? onboarding;

    try {
      final progress = await ref
          .read(onboardingRepositoryProvider)
          .loadProgress();

      onboarding = progress?.data;
    } catch (_) {
      // Continue with Supabase Auth metadata as a fallback.
    }

    final onboardingName = onboarding?.name?.trim();

    final rawAuthName =
        metadata['name'] ??
        metadata['full_name'] ??
        metadata['display_name'] ??
        metadata['display-name'];

    final authName = rawAuthName is String ? rawAuthName.trim() : '';

    UserProfile? profileToSave;

    if (onboardingName != null && onboardingName.isNotEmpty) {
      profileToSave = existing == null
          ? OnboardingProfileMapper.fromOnboarding(
              userId: userId,
              onboarding: onboarding!,
            )
          : existing.copyWith(name: onboardingName);
    } else if (authName.isNotEmpty) {
      profileToSave = existing == null
          ? UserProfile(userId: userId, name: authName)
          : existing.copyWith(name: authName);
    }

    if (profileToSave != null) {
      await repository.saveProfile(profileToSave);
    }
  }

  yield* repository.watchProfile(userId);
}
