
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

  return UserProfileRepository(
    database.userProfileDao,
    Supabase.instance.client,
  );
}

/// Restores the cloud profile or migrates the existing local profile.
///
/// Priority:
/// 1. Existing Supabase profile.
/// 2. Locally edited profile name.
/// 3. Saved onboarding name.
/// 4. Google/Auth name as a fallback.
@riverpod
Stream<UserProfile?> userProfile(Ref ref, String userId) async* {
  final repository = ref.watch(userProfileRepositoryProvider);

  // Cloud profile always wins when it exists.
  final remote = await repository.getRemoteProfile(userId);

  if (remote != null) {
    await repository.cacheProfile(remote);
    yield* repository.watchProfile(userId);
    return;
  }

  // No cloud profile: inspect the existing local profile.
  final local = await repository.getLocalProfile(userId);

  OnboardingData? onboarding;

  try {
    final progress = await ref
        .read(onboardingRepositoryProvider)
        .loadProgress();

    onboarding = progress?.data;
  } catch (_) {
    // Continue with local profile or Auth fallback.
  }

  final currentUser = Supabase.instance.client.auth.currentUser;

  final metadata = currentUser?.id == userId
      ? currentUser?.userMetadata ?? <String, dynamic>{}
      : <String, dynamic>{};

  final rawAuthName = metadata['name'] ??
      metadata['full_name'] ??
      metadata['display_name'] ??
      metadata['display-name'];

  final authName =
      rawAuthName is String ? _clean(rawAuthName) : null;

  final onboardingName = _clean(onboarding?.name);
  final localName = _clean(local?.name);

  final localNameIsAuthName = localName != null &&
      authName != null &&
      localName.toLowerCase() == authName.toLowerCase();

  final preferredName = localName != null && !localNameIsAuthName
      ? localName
      : onboardingName ?? localName ?? authName;

  if (preferredName != null) {
    final profile = UserProfile(
      userId: userId,
      name: preferredName,
      dateOfBirth: local?.dateOfBirth ?? onboarding?.dateOfBirth,
      country: _clean(local?.country) ?? _clean(onboarding?.country),
      state: _clean(local?.state) ?? _clean(onboarding?.state),
      city: _clean(local?.city) ?? _clean(onboarding?.city),
      avatarUrl: local?.avatarUrl,
      createdAt: local?.createdAt,
      updatedAt: local?.updatedAt,
    );

    // Save the migrated profile to Supabase and update the local cache.
    await repository.saveProfile(profile);
  }

  yield* repository.watchProfile(userId);
}

String? _clean(String? value) {
  final cleaned = value?.trim();

  if (cleaned == null || cleaned.isEmpty) return null;

  return cleaned;
}
