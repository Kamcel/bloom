// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userProfileRepository)
final userProfileRepositoryProvider = UserProfileRepositoryProvider._();

final class UserProfileRepositoryProvider
    extends
        $FunctionalProvider<
          UserProfileRepository,
          UserProfileRepository,
          UserProfileRepository
        >
    with $Provider<UserProfileRepository> {
  UserProfileRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userProfileRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userProfileRepositoryHash();

  @$internal
  @override
  $ProviderElement<UserProfileRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UserProfileRepository create(Ref ref) {
    return userProfileRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserProfileRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserProfileRepository>(value),
    );
  }
}

String _$userProfileRepositoryHash() =>
    r'35aa273fe207e4a228b3e7b3e2634cae8bf92423';

/// Restores the cloud profile or migrates the existing local profile.
///
/// Priority:
/// 1. Existing Supabase profile.
/// 2. Locally edited profile name.
/// 3. Saved onboarding name.
/// 4. Google/Auth name as a fallback.

@ProviderFor(userProfile)
final userProfileProvider = UserProfileFamily._();

/// Restores the cloud profile or migrates the existing local profile.
///
/// Priority:
/// 1. Existing Supabase profile.
/// 2. Locally edited profile name.
/// 3. Saved onboarding name.
/// 4. Google/Auth name as a fallback.

final class UserProfileProvider
    extends
        $FunctionalProvider<
          AsyncValue<UserProfile?>,
          UserProfile?,
          Stream<UserProfile?>
        >
    with $FutureModifier<UserProfile?>, $StreamProvider<UserProfile?> {
  /// Restores the cloud profile or migrates the existing local profile.
  ///
  /// Priority:
  /// 1. Existing Supabase profile.
  /// 2. Locally edited profile name.
  /// 3. Saved onboarding name.
  /// 4. Google/Auth name as a fallback.
  UserProfileProvider._({
    required UserProfileFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'userProfileProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userProfileHash();

  @override
  String toString() {
    return r'userProfileProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<UserProfile?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<UserProfile?> create(Ref ref) {
    final argument = this.argument as String;
    return userProfile(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UserProfileProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userProfileHash() => r'c25e18a1328639413246851021c17513cb6b0227';

/// Restores the cloud profile or migrates the existing local profile.
///
/// Priority:
/// 1. Existing Supabase profile.
/// 2. Locally edited profile name.
/// 3. Saved onboarding name.
/// 4. Google/Auth name as a fallback.

final class UserProfileFamily extends $Family
    with $FunctionalFamilyOverride<Stream<UserProfile?>, String> {
  UserProfileFamily._()
    : super(
        retry: null,
        name: r'userProfileProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Restores the cloud profile or migrates the existing local profile.
  ///
  /// Priority:
  /// 1. Existing Supabase profile.
  /// 2. Locally edited profile name.
  /// 3. Saved onboarding name.
  /// 4. Google/Auth name as a fallback.

  UserProfileProvider call(String userId) =>
      UserProfileProvider._(argument: userId, from: this);

  @override
  String toString() => r'userProfileProvider';
}
