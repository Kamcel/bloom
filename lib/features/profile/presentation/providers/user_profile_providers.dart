
import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/onboarding/data/models/onboarding_data.dart';
import 'package:bloom/features/onboarding/presentation/providers/onboarding_provider.dart';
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

/// Ensures the local profile contains available onboarding information.
///
/// Existing user-edited values are preserved. Missing personal information
/// is filled from onboarding, with Supabase Auth used as a name fallback.
@riverpod
Stream<UserProfile?> userProfile(Ref ref, String userId) async* {
  final repository = ref.watch(userProfileRepositoryProvider);

  final existing = await repository.getProfile(userId);

  OnboardingData? onboarding;

  try {
    final progress = await ref
        .read(onboardingRepositoryProvider)
        .loadProgress();

    onboarding = progress?.data;
  } catch (_) {
    // Onboarding may be unavailable. Continue with existing data or auth.
  }

  final currentUser = Supabase.instance.client.auth.currentUser;

  final metadata = currentUser?.id == userId
      ? currentUser?.userMetadata ?? <String, dynamic>{}
      : <String, dynamic>{};

  final rawAuthName =
      metadata['name'] ??
      metadata['full_name'] ??
      metadata['display_name'] ??
      metadata['display-name'];

  final authName = rawAuthName is String ? _clean(rawAuthName) : null;
  final onboardingName = _clean(onboarding?.name);

  UserProfile? profileToSave;

  if (existing == null) {
    final name = onboardingName ?? authName;

    if (name != null) {
      profileToSave = UserProfile(
        userId: userId,
        name: name,
        dateOfBirth: onboarding?.dateOfBirth,
        country: _clean(onboarding?.country),
        state: _clean(onboarding?.state),
        city: _clean(onboarding?.city),
      );
    }
  } else {
    profileToSave = existing.copyWith(
      name: _clean(existing.name) ?? onboardingName ?? authName ?? existing.name,
      dateOfBirth: existing.dateOfBirth ?? onboarding?.dateOfBirth,
      country: _clean(existing.country) ?? _clean(onboarding?.country),
      state: _clean(existing.state) ?? _clean(onboarding?.state),
      city: _clean(existing.city) ?? _clean(onboarding?.city),
    );
  }

  // Avoid unnecessary database writes.
  if (profileToSave != null && profileToSave != existing) {
    await repository.saveProfile(profileToSave);
  }

  yield* repository.watchProfile(userId);
}

String? _clean(String? value) {
  final cleaned = value?.trim();

  if (cleaned == null || cleaned.isEmpty) return null;

  return cleaned;
}
