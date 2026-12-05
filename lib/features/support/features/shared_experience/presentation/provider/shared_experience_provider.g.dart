// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_experience_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(experienceSubmissionLocalDataSource)
final experienceSubmissionLocalDataSourceProvider =
    ExperienceSubmissionLocalDataSourceProvider._();

final class ExperienceSubmissionLocalDataSourceProvider
    extends
        $FunctionalProvider<
          ExperienceSubmissionLocalDataSource,
          ExperienceSubmissionLocalDataSource,
          ExperienceSubmissionLocalDataSource
        >
    with $Provider<ExperienceSubmissionLocalDataSource> {
  ExperienceSubmissionLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'experienceSubmissionLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$experienceSubmissionLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<ExperienceSubmissionLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExperienceSubmissionLocalDataSource create(Ref ref) {
    return experienceSubmissionLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExperienceSubmissionLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExperienceSubmissionLocalDataSource>(
        value,
      ),
    );
  }
}

String _$experienceSubmissionLocalDataSourceHash() =>
    r'a9ebc974723634aa679664f3dcf75e5074d969ce';

@ProviderFor(experienceSubmissionRepository)
final experienceSubmissionRepositoryProvider =
    ExperienceSubmissionRepositoryProvider._();

final class ExperienceSubmissionRepositoryProvider
    extends
        $FunctionalProvider<
          ExperienceSubmissionRepository,
          ExperienceSubmissionRepository,
          ExperienceSubmissionRepository
        >
    with $Provider<ExperienceSubmissionRepository> {
  ExperienceSubmissionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'experienceSubmissionRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$experienceSubmissionRepositoryHash();

  @$internal
  @override
  $ProviderElement<ExperienceSubmissionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExperienceSubmissionRepository create(Ref ref) {
    return experienceSubmissionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExperienceSubmissionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExperienceSubmissionRepository>(
        value,
      ),
    );
  }
}

String _$experienceSubmissionRepositoryHash() =>
    r'b87da152156150bd74ac4dcda93cd2377071db3d';

@ProviderFor(sharedExperienceLocalDataSource)
final sharedExperienceLocalDataSourceProvider =
    SharedExperienceLocalDataSourceProvider._();

final class SharedExperienceLocalDataSourceProvider
    extends
        $FunctionalProvider<
          SharedExperienceLocalDataSource,
          SharedExperienceLocalDataSource,
          SharedExperienceLocalDataSource
        >
    with $Provider<SharedExperienceLocalDataSource> {
  SharedExperienceLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedExperienceLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedExperienceLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<SharedExperienceLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedExperienceLocalDataSource create(Ref ref) {
    return sharedExperienceLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedExperienceLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedExperienceLocalDataSource>(
        value,
      ),
    );
  }
}

String _$sharedExperienceLocalDataSourceHash() =>
    r'c08c827f682546f0f1018411fbc8469d046371b0';

@ProviderFor(sharedExperienceRepository)
final sharedExperienceRepositoryProvider =
    SharedExperienceRepositoryProvider._();

final class SharedExperienceRepositoryProvider
    extends
        $FunctionalProvider<
          SharedExperienceRepository,
          SharedExperienceRepository,
          SharedExperienceRepository
        >
    with $Provider<SharedExperienceRepository> {
  SharedExperienceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedExperienceRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedExperienceRepositoryHash();

  @$internal
  @override
  $ProviderElement<SharedExperienceRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedExperienceRepository create(Ref ref) {
    return sharedExperienceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedExperienceRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedExperienceRepository>(value),
    );
  }
}

String _$sharedExperienceRepositoryHash() =>
    r'a6de4f364ed19bd9771d46de0b0e9540a7f2c6b5';

/// Watches all locally saved submissions.

@ProviderFor(experienceSubmissions)
final experienceSubmissionsProvider = ExperienceSubmissionsProvider._();

/// Watches all locally saved submissions.

final class ExperienceSubmissionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ExperienceSubmission>>,
          List<ExperienceSubmission>,
          Stream<List<ExperienceSubmission>>
        >
    with
        $FutureModifier<List<ExperienceSubmission>>,
        $StreamProvider<List<ExperienceSubmission>> {
  /// Watches all locally saved submissions.
  ExperienceSubmissionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'experienceSubmissionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$experienceSubmissionsHash();

  @$internal
  @override
  $StreamProviderElement<List<ExperienceSubmission>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<ExperienceSubmission>> create(Ref ref) {
    return experienceSubmissions(ref);
  }
}

String _$experienceSubmissionsHash() =>
    r'dc6f852d341fef0284f564d42e08d7e1f9c34e1f';

/// Retrieves a submission by its ID.

@ProviderFor(experienceSubmission)
final experienceSubmissionProvider = ExperienceSubmissionFamily._();

/// Retrieves a submission by its ID.

final class ExperienceSubmissionProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExperienceSubmission?>,
          ExperienceSubmission?,
          FutureOr<ExperienceSubmission?>
        >
    with
        $FutureModifier<ExperienceSubmission?>,
        $FutureProvider<ExperienceSubmission?> {
  /// Retrieves a submission by its ID.
  ExperienceSubmissionProvider._({
    required ExperienceSubmissionFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'experienceSubmissionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$experienceSubmissionHash();

  @override
  String toString() {
    return r'experienceSubmissionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ExperienceSubmission?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ExperienceSubmission?> create(Ref ref) {
    final argument = this.argument as String;
    return experienceSubmission(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ExperienceSubmissionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$experienceSubmissionHash() =>
    r'ccf5cba45e9e6193f8f74c54e76def3facc54735';

/// Retrieves a submission by its ID.

final class ExperienceSubmissionFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ExperienceSubmission?>, String> {
  ExperienceSubmissionFamily._()
    : super(
        retry: null,
        name: r'experienceSubmissionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Retrieves a submission by its ID.

  ExperienceSubmissionProvider call(String id) =>
      ExperienceSubmissionProvider._(argument: id, from: this);

  @override
  String toString() => r'experienceSubmissionProvider';
}

/// Watches all approved experiences cached locally.

@ProviderFor(sharedExperiences)
final sharedExperiencesProvider = SharedExperiencesProvider._();

/// Watches all approved experiences cached locally.

final class SharedExperiencesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SharedExperience>>,
          List<SharedExperience>,
          Stream<List<SharedExperience>>
        >
    with
        $FutureModifier<List<SharedExperience>>,
        $StreamProvider<List<SharedExperience>> {
  /// Watches all approved experiences cached locally.
  SharedExperiencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedExperiencesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedExperiencesHash();

  @$internal
  @override
  $StreamProviderElement<List<SharedExperience>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<SharedExperience>> create(Ref ref) {
    return sharedExperiences(ref);
  }
}

String _$sharedExperiencesHash() => r'2a548e1d2d80abf1ff7b5a170e072b93d93792a9';

/// Retrieves a specific shared experience.

@ProviderFor(sharedExperience)
final sharedExperienceProvider = SharedExperienceFamily._();

/// Retrieves a specific shared experience.

final class SharedExperienceProvider
    extends
        $FunctionalProvider<
          AsyncValue<SharedExperience?>,
          SharedExperience?,
          FutureOr<SharedExperience?>
        >
    with
        $FutureModifier<SharedExperience?>,
        $FutureProvider<SharedExperience?> {
  /// Retrieves a specific shared experience.
  SharedExperienceProvider._({
    required SharedExperienceFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'sharedExperienceProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sharedExperienceHash();

  @override
  String toString() {
    return r'sharedExperienceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<SharedExperience?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SharedExperience?> create(Ref ref) {
    final argument = this.argument as String;
    return sharedExperience(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SharedExperienceProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sharedExperienceHash() => r'e271822a1c8ef9c164610e7b9d2e24eb5dd28e14';

/// Retrieves a specific shared experience.

final class SharedExperienceFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<SharedExperience?>, String> {
  SharedExperienceFamily._()
    : super(
        retry: null,
        name: r'sharedExperienceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Retrieves a specific shared experience.

  SharedExperienceProvider call(String id) =>
      SharedExperienceProvider._(argument: id, from: this);

  @override
  String toString() => r'sharedExperienceProvider';
}

/// Watches shared experiences belonging to a category.

@ProviderFor(experiencesByCategory)
final experiencesByCategoryProvider = ExperiencesByCategoryFamily._();

/// Watches shared experiences belonging to a category.

final class ExperiencesByCategoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SharedExperience>>,
          List<SharedExperience>,
          FutureOr<List<SharedExperience>>
        >
    with
        $FutureModifier<List<SharedExperience>>,
        $FutureProvider<List<SharedExperience>> {
  /// Watches shared experiences belonging to a category.
  ExperiencesByCategoryProvider._({
    required ExperiencesByCategoryFamily super.from,
    required ExperienceCategory super.argument,
  }) : super(
         retry: null,
         name: r'experiencesByCategoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$experiencesByCategoryHash();

  @override
  String toString() {
    return r'experiencesByCategoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<SharedExperience>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SharedExperience>> create(Ref ref) {
    final argument = this.argument as ExperienceCategory;
    return experiencesByCategory(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ExperiencesByCategoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$experiencesByCategoryHash() =>
    r'b9a55b595476ce43b78798d60c16f4cbfdef79a2';

/// Watches shared experiences belonging to a category.

final class ExperiencesByCategoryFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<SharedExperience>>,
          ExperienceCategory
        > {
  ExperiencesByCategoryFamily._()
    : super(
        retry: null,
        name: r'experiencesByCategoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watches shared experiences belonging to a category.

  ExperiencesByCategoryProvider call(ExperienceCategory category) =>
      ExperiencesByCategoryProvider._(argument: category, from: this);

  @override
  String toString() => r'experiencesByCategoryProvider';
}

@ProviderFor(experienceSubmissionRemoteDataSource)
final experienceSubmissionRemoteDataSourceProvider =
    ExperienceSubmissionRemoteDataSourceProvider._();

final class ExperienceSubmissionRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          ExperienceSubmissionRemoteDataSource,
          ExperienceSubmissionRemoteDataSource,
          ExperienceSubmissionRemoteDataSource
        >
    with $Provider<ExperienceSubmissionRemoteDataSource> {
  ExperienceSubmissionRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'experienceSubmissionRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$experienceSubmissionRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<ExperienceSubmissionRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExperienceSubmissionRemoteDataSource create(Ref ref) {
    return experienceSubmissionRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExperienceSubmissionRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<ExperienceSubmissionRemoteDataSource>(value),
    );
  }
}

String _$experienceSubmissionRemoteDataSourceHash() =>
    r'a33285c7eae0f1c43371bbd12ff846c26d16fe61';

@ProviderFor(sharedExperienceRemoteDataSource)
final sharedExperienceRemoteDataSourceProvider =
    SharedExperienceRemoteDataSourceProvider._();

final class SharedExperienceRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          SharedExperienceRemoteDataSource,
          SharedExperienceRemoteDataSource,
          SharedExperienceRemoteDataSource
        >
    with $Provider<SharedExperienceRemoteDataSource> {
  SharedExperienceRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedExperienceRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedExperienceRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<SharedExperienceRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedExperienceRemoteDataSource create(Ref ref) {
    return sharedExperienceRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedExperienceRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedExperienceRemoteDataSource>(
        value,
      ),
    );
  }
}

String _$sharedExperienceRemoteDataSourceHash() =>
    r'4439da47f36bf48d83c9233d55c344e398fff689';
