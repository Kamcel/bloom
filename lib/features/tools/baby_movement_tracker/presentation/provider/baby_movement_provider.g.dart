// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baby_movement_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the local Baby Movement data source.

@ProviderFor(babyMovementLocalDataSource)
final babyMovementLocalDataSourceProvider =
    BabyMovementLocalDataSourceProvider._();

/// Provides the local Baby Movement data source.

final class BabyMovementLocalDataSourceProvider
    extends
        $FunctionalProvider<
          BabyMovementLocalDataSource,
          BabyMovementLocalDataSource,
          BabyMovementLocalDataSource
        >
    with $Provider<BabyMovementLocalDataSource> {
  /// Provides the local Baby Movement data source.
  BabyMovementLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'babyMovementLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$babyMovementLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<BabyMovementLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BabyMovementLocalDataSource create(Ref ref) {
    return babyMovementLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BabyMovementLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BabyMovementLocalDataSource>(value),
    );
  }
}

String _$babyMovementLocalDataSourceHash() =>
    r'ca1b94cba94f1ea13157b84148061a28069f4aeb';

/// Provides the Baby Movement repository.

@ProviderFor(babyMovementRepository)
final babyMovementRepositoryProvider = BabyMovementRepositoryProvider._();

/// Provides the Baby Movement repository.

final class BabyMovementRepositoryProvider
    extends
        $FunctionalProvider<
          BabyMovementRepository,
          BabyMovementRepository,
          BabyMovementRepository
        >
    with $Provider<BabyMovementRepository> {
  /// Provides the Baby Movement repository.
  BabyMovementRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'babyMovementRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$babyMovementRepositoryHash();

  @$internal
  @override
  $ProviderElement<BabyMovementRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BabyMovementRepository create(Ref ref) {
    return babyMovementRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BabyMovementRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BabyMovementRepository>(value),
    );
  }
}

String _$babyMovementRepositoryHash() =>
    r'99caf1575e9272c3e21f58d112de40712e93595c';

/// Watches the currently active movement session.

@ProviderFor(activeBabyMovementSession)
final activeBabyMovementSessionProvider = ActiveBabyMovementSessionProvider._();

/// Watches the currently active movement session.

final class ActiveBabyMovementSessionProvider
    extends
        $FunctionalProvider<
          AsyncValue<MovementSession?>,
          MovementSession?,
          Stream<MovementSession?>
        >
    with $FutureModifier<MovementSession?>, $StreamProvider<MovementSession?> {
  /// Watches the currently active movement session.
  ActiveBabyMovementSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeBabyMovementSessionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeBabyMovementSessionHash();

  @$internal
  @override
  $StreamProviderElement<MovementSession?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MovementSession?> create(Ref ref) {
    return activeBabyMovementSession(ref);
  }
}

String _$activeBabyMovementSessionHash() =>
    r'23962b52869e42be575b5cb34f6842179f678db5';

/// Watches completed movement session history.

@ProviderFor(babyMovementSessionHistory)
final babyMovementSessionHistoryProvider =
    BabyMovementSessionHistoryProvider._();

/// Watches completed movement session history.

final class BabyMovementSessionHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MovementSession>>,
          List<MovementSession>,
          Stream<List<MovementSession>>
        >
    with
        $FutureModifier<List<MovementSession>>,
        $StreamProvider<List<MovementSession>> {
  /// Watches completed movement session history.
  BabyMovementSessionHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'babyMovementSessionHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$babyMovementSessionHistoryHash();

  @$internal
  @override
  $StreamProviderElement<List<MovementSession>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<MovementSession>> create(Ref ref) {
    return babyMovementSessionHistory(ref);
  }
}

String _$babyMovementSessionHistoryHash() =>
    r'3d1d8663dda1297e47f19b453193881f974caefc';

/// Watches a particular movement session.

@ProviderFor(babyMovementSessionById)
final babyMovementSessionByIdProvider = BabyMovementSessionByIdFamily._();

/// Watches a particular movement session.

final class BabyMovementSessionByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<MovementSession?>,
          MovementSession?,
          Stream<MovementSession?>
        >
    with $FutureModifier<MovementSession?>, $StreamProvider<MovementSession?> {
  /// Watches a particular movement session.
  BabyMovementSessionByIdProvider._({
    required BabyMovementSessionByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'babyMovementSessionByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$babyMovementSessionByIdHash();

  @override
  String toString() {
    return r'babyMovementSessionByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<MovementSession?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MovementSession?> create(Ref ref) {
    final argument = this.argument as String;
    return babyMovementSessionById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BabyMovementSessionByIdProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$babyMovementSessionByIdHash() =>
    r'5cbcd062eb6e944d3fdb27e3d956fef0da2b01bc';

/// Watches a particular movement session.

final class BabyMovementSessionByIdFamily extends $Family
    with $FunctionalFamilyOverride<Stream<MovementSession?>, String> {
  BabyMovementSessionByIdFamily._()
    : super(
        retry: null,
        name: r'babyMovementSessionByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watches a particular movement session.

  BabyMovementSessionByIdProvider call(String id) =>
      BabyMovementSessionByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'babyMovementSessionByIdProvider';
}
