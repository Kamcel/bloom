// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contraction_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the local contraction data source.

@ProviderFor(contractionLocalDataSource)
final contractionLocalDataSourceProvider =
    ContractionLocalDataSourceProvider._();

/// Provides the local contraction data source.

final class ContractionLocalDataSourceProvider
    extends
        $FunctionalProvider<
          ContractionLocalDataSource,
          ContractionLocalDataSource,
          ContractionLocalDataSource
        >
    with $Provider<ContractionLocalDataSource> {
  /// Provides the local contraction data source.
  ContractionLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contractionLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contractionLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<ContractionLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ContractionLocalDataSource create(Ref ref) {
    return contractionLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ContractionLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ContractionLocalDataSource>(value),
    );
  }
}

String _$contractionLocalDataSourceHash() =>
    r'b038916381f9d5c32583e38573018d8c22c15bbc';

/// Provides the contraction repository.

@ProviderFor(contractionRepository)
final contractionRepositoryProvider = ContractionRepositoryProvider._();

/// Provides the contraction repository.

final class ContractionRepositoryProvider
    extends
        $FunctionalProvider<
          ContractionRepository,
          ContractionRepository,
          ContractionRepository
        >
    with $Provider<ContractionRepository> {
  /// Provides the contraction repository.
  ContractionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contractionRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contractionRepositoryHash();

  @$internal
  @override
  $ProviderElement<ContractionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ContractionRepository create(Ref ref) {
    return contractionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ContractionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ContractionRepository>(value),
    );
  }
}

String _$contractionRepositoryHash() =>
    r'bccb708ec46f032870ad69ee618961f42447e8b6';

/// Retrieves the currently active contraction session.

@ProviderFor(activeContractionSession)
final activeContractionSessionProvider = ActiveContractionSessionProvider._();

/// Retrieves the currently active contraction session.

final class ActiveContractionSessionProvider
    extends
        $FunctionalProvider<
          AsyncValue<ContractionSession?>,
          ContractionSession?,
          FutureOr<ContractionSession?>
        >
    with
        $FutureModifier<ContractionSession?>,
        $FutureProvider<ContractionSession?> {
  /// Retrieves the currently active contraction session.
  ActiveContractionSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeContractionSessionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeContractionSessionHash();

  @$internal
  @override
  $FutureProviderElement<ContractionSession?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ContractionSession?> create(Ref ref) {
    return activeContractionSession(ref);
  }
}

String _$activeContractionSessionHash() =>
    r'451c07d17f62e7a831b268caa19948f5d6675784';

/// Retrieves the completed contraction session history.

@ProviderFor(contractionSessionHistory)
final contractionSessionHistoryProvider = ContractionSessionHistoryProvider._();

/// Retrieves the completed contraction session history.

final class ContractionSessionHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ContractionSession>>,
          List<ContractionSession>,
          FutureOr<List<ContractionSession>>
        >
    with
        $FutureModifier<List<ContractionSession>>,
        $FutureProvider<List<ContractionSession>> {
  /// Retrieves the completed contraction session history.
  ContractionSessionHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contractionSessionHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contractionSessionHistoryHash();

  @$internal
  @override
  $FutureProviderElement<List<ContractionSession>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ContractionSession>> create(Ref ref) {
    return contractionSessionHistory(ref);
  }
}

String _$contractionSessionHistoryHash() =>
    r'1149c0a976ded4c8048f7a12fbbabc45d8d9a87d';

/// Retrieves a contraction session by its ID.

@ProviderFor(contractionSessionById)
final contractionSessionByIdProvider = ContractionSessionByIdFamily._();

/// Retrieves a contraction session by its ID.

final class ContractionSessionByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<ContractionSession?>,
          ContractionSession?,
          FutureOr<ContractionSession?>
        >
    with
        $FutureModifier<ContractionSession?>,
        $FutureProvider<ContractionSession?> {
  /// Retrieves a contraction session by its ID.
  ContractionSessionByIdProvider._({
    required ContractionSessionByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'contractionSessionByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$contractionSessionByIdHash();

  @override
  String toString() {
    return r'contractionSessionByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ContractionSession?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ContractionSession?> create(Ref ref) {
    final argument = this.argument as String;
    return contractionSessionById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ContractionSessionByIdProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$contractionSessionByIdHash() =>
    r'09f91cfbbd8ef3cda4b6dab189a4928f300cdc8f';

/// Retrieves a contraction session by its ID.

final class ContractionSessionByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ContractionSession?>, String> {
  ContractionSessionByIdFamily._()
    : super(
        retry: null,
        name: r'contractionSessionByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Retrieves a contraction session by its ID.

  ContractionSessionByIdProvider call(String id) =>
      ContractionSessionByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'contractionSessionByIdProvider';
}
