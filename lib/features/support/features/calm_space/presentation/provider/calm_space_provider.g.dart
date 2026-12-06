// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calm_space_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the static Calm Space practice catalogue.

@ProviderFor(calmPractices)
final calmPracticesProvider = CalmPracticesProvider._();

/// Provides the static Calm Space practice catalogue.

final class CalmPracticesProvider
    extends
        $FunctionalProvider<
          List<CalmPractice>,
          List<CalmPractice>,
          List<CalmPractice>
        >
    with $Provider<List<CalmPractice>> {
  /// Provides the static Calm Space practice catalogue.
  CalmPracticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calmPracticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calmPracticesHash();

  @$internal
  @override
  $ProviderElement<List<CalmPractice>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<CalmPractice> create(Ref ref) {
    return calmPractices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<CalmPractice> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<CalmPractice>>(value),
    );
  }
}

String _$calmPracticesHash() => r'd402580f439c9ae9e6693f43f2996b0c20c20b64';

/// Retrieves a practice by its ID.

@ProviderFor(calmPracticeById)
final calmPracticeByIdProvider = CalmPracticeByIdFamily._();

/// Retrieves a practice by its ID.

final class CalmPracticeByIdProvider
    extends $FunctionalProvider<CalmPractice?, CalmPractice?, CalmPractice?>
    with $Provider<CalmPractice?> {
  /// Retrieves a practice by its ID.
  CalmPracticeByIdProvider._({
    required CalmPracticeByIdFamily super.from,
    required CalmPracticeId super.argument,
  }) : super(
         retry: null,
         name: r'calmPracticeByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$calmPracticeByIdHash();

  @override
  String toString() {
    return r'calmPracticeByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<CalmPractice?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CalmPractice? create(Ref ref) {
    final argument = this.argument as CalmPracticeId;
    return calmPracticeById(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalmPractice? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalmPractice?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CalmPracticeByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$calmPracticeByIdHash() => r'82c3c511ad6a95dd299ef948d23b3844fef5ee9e';

/// Retrieves a practice by its ID.

final class CalmPracticeByIdFamily extends $Family
    with $FunctionalFamilyOverride<CalmPractice?, CalmPracticeId> {
  CalmPracticeByIdFamily._()
    : super(
        retry: null,
        name: r'calmPracticeByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Retrieves a practice by its ID.

  CalmPracticeByIdProvider call(CalmPracticeId id) =>
      CalmPracticeByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'calmPracticeByIdProvider';
}

/// Provides the local Calm Space session data source.

@ProviderFor(calmSessionLocalDataSource)
final calmSessionLocalDataSourceProvider =
    CalmSessionLocalDataSourceProvider._();

/// Provides the local Calm Space session data source.

final class CalmSessionLocalDataSourceProvider
    extends
        $FunctionalProvider<
          CalmSessionLocalDataSource,
          CalmSessionLocalDataSource,
          CalmSessionLocalDataSource
        >
    with $Provider<CalmSessionLocalDataSource> {
  /// Provides the local Calm Space session data source.
  CalmSessionLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calmSessionLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calmSessionLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<CalmSessionLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CalmSessionLocalDataSource create(Ref ref) {
    return calmSessionLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalmSessionLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalmSessionLocalDataSource>(value),
    );
  }
}

String _$calmSessionLocalDataSourceHash() =>
    r'955c1897c18dbde93fed90825326f8de09d166ca';

/// Provides the Calm Space session repository.

@ProviderFor(calmSessionRepository)
final calmSessionRepositoryProvider = CalmSessionRepositoryProvider._();

/// Provides the Calm Space session repository.

final class CalmSessionRepositoryProvider
    extends
        $FunctionalProvider<
          CalmSessionRepository,
          CalmSessionRepository,
          CalmSessionRepository
        >
    with $Provider<CalmSessionRepository> {
  /// Provides the Calm Space session repository.
  CalmSessionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calmSessionRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calmSessionRepositoryHash();

  @$internal
  @override
  $ProviderElement<CalmSessionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CalmSessionRepository create(Ref ref) {
    return calmSessionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalmSessionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalmSessionRepository>(value),
    );
  }
}

String _$calmSessionRepositoryHash() =>
    r'0165a11d37c459f498912d5a719633cb808b4491';

/// Watches the mother's completed Calm Space session history.

@ProviderFor(calmSessionHistory)
final calmSessionHistoryProvider = CalmSessionHistoryProvider._();

/// Watches the mother's completed Calm Space session history.

final class CalmSessionHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CalmSession>>,
          List<CalmSession>,
          Stream<List<CalmSession>>
        >
    with
        $FutureModifier<List<CalmSession>>,
        $StreamProvider<List<CalmSession>> {
  /// Watches the mother's completed Calm Space session history.
  CalmSessionHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calmSessionHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calmSessionHistoryHash();

  @$internal
  @override
  $StreamProviderElement<List<CalmSession>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CalmSession>> create(Ref ref) {
    return calmSessionHistory(ref);
  }
}

String _$calmSessionHistoryHash() =>
    r'd61bacbf44ee36d847f92196db40cabbfb017b58';

/// Retrieves a completed session by its ID.

@ProviderFor(calmSessionById)
final calmSessionByIdProvider = CalmSessionByIdFamily._();

/// Retrieves a completed session by its ID.

final class CalmSessionByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<CalmSession?>,
          CalmSession?,
          FutureOr<CalmSession?>
        >
    with $FutureModifier<CalmSession?>, $FutureProvider<CalmSession?> {
  /// Retrieves a completed session by its ID.
  CalmSessionByIdProvider._({
    required CalmSessionByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'calmSessionByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$calmSessionByIdHash();

  @override
  String toString() {
    return r'calmSessionByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CalmSession?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CalmSession?> create(Ref ref) {
    final argument = this.argument as String;
    return calmSessionById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CalmSessionByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$calmSessionByIdHash() => r'1eaaf819060576964dae7e6f46eca64b4597dba7';

/// Retrieves a completed session by its ID.

final class CalmSessionByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CalmSession?>, String> {
  CalmSessionByIdFamily._()
    : super(
        retry: null,
        name: r'calmSessionByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Retrieves a completed session by its ID.

  CalmSessionByIdProvider call(String id) =>
      CalmSessionByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'calmSessionByIdProvider';
}

/// Retrieves completed sessions for a particular practice.

@ProviderFor(calmSessionsByPractice)
final calmSessionsByPracticeProvider = CalmSessionsByPracticeFamily._();

/// Retrieves completed sessions for a particular practice.

final class CalmSessionsByPracticeProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CalmSession>>,
          List<CalmSession>,
          FutureOr<List<CalmSession>>
        >
    with
        $FutureModifier<List<CalmSession>>,
        $FutureProvider<List<CalmSession>> {
  /// Retrieves completed sessions for a particular practice.
  CalmSessionsByPracticeProvider._({
    required CalmSessionsByPracticeFamily super.from,
    required CalmPracticeId super.argument,
  }) : super(
         retry: null,
         name: r'calmSessionsByPracticeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$calmSessionsByPracticeHash();

  @override
  String toString() {
    return r'calmSessionsByPracticeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CalmSession>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CalmSession>> create(Ref ref) {
    final argument = this.argument as CalmPracticeId;
    return calmSessionsByPractice(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CalmSessionsByPracticeProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$calmSessionsByPracticeHash() =>
    r'e4fa4c0c57147b69d51d445ba5ac1f08b17fcc06';

/// Retrieves completed sessions for a particular practice.

final class CalmSessionsByPracticeFamily extends $Family
    with
        $FunctionalFamilyOverride<FutureOr<List<CalmSession>>, CalmPracticeId> {
  CalmSessionsByPracticeFamily._()
    : super(
        retry: null,
        name: r'calmSessionsByPracticeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Retrieves completed sessions for a particular practice.

  CalmSessionsByPracticeProvider call(CalmPracticeId practiceId) =>
      CalmSessionsByPracticeProvider._(argument: practiceId, from: this);

  @override
  String toString() => r'calmSessionsByPracticeProvider';
}
