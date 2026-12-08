// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phr_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the local PHR data source.

@ProviderFor(phrLocalDataSource)
final phrLocalDataSourceProvider = PhrLocalDataSourceProvider._();

/// Provides the local PHR data source.

final class PhrLocalDataSourceProvider
    extends
        $FunctionalProvider<
          PhrLocalDataSource,
          PhrLocalDataSource,
          PhrLocalDataSource
        >
    with $Provider<PhrLocalDataSource> {
  /// Provides the local PHR data source.
  PhrLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'phrLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$phrLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<PhrLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PhrLocalDataSource create(Ref ref) {
    return phrLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhrLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhrLocalDataSource>(value),
    );
  }
}

String _$phrLocalDataSourceHash() =>
    r'cbe6ca4f66c66324cf26b4275b6d94d38152b1fb';

/// Provides the PHR repository.

@ProviderFor(phrRepository)
final phrRepositoryProvider = PhrRepositoryProvider._();

/// Provides the PHR repository.

final class PhrRepositoryProvider
    extends $FunctionalProvider<PhrRepository, PhrRepository, PhrRepository>
    with $Provider<PhrRepository> {
  /// Provides the PHR repository.
  PhrRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'phrRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$phrRepositoryHash();

  @$internal
  @override
  $ProviderElement<PhrRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PhrRepository create(Ref ref) {
    return phrRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhrRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhrRepository>(value),
    );
  }
}

String _$phrRepositoryHash() => r'af126b4f3f1332bb8496799fb1f9abd19c859a35';

/// Watches all health records.

@ProviderFor(phrRecords)
final phrRecordsProvider = PhrRecordsProvider._();

/// Watches all health records.

final class PhrRecordsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PhrRecord>>,
          List<PhrRecord>,
          Stream<List<PhrRecord>>
        >
    with $FutureModifier<List<PhrRecord>>, $StreamProvider<List<PhrRecord>> {
  /// Watches all health records.
  PhrRecordsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'phrRecordsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$phrRecordsHash();

  @$internal
  @override
  $StreamProviderElement<List<PhrRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PhrRecord>> create(Ref ref) {
    return phrRecords(ref);
  }
}

String _$phrRecordsHash() => r'21a91292d8d8871aee282c1fad197407c3bbee02';

/// Retrieves a health record by ID.

@ProviderFor(phrRecordById)
final phrRecordByIdProvider = PhrRecordByIdFamily._();

/// Retrieves a health record by ID.

final class PhrRecordByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<PhrRecord?>,
          PhrRecord?,
          FutureOr<PhrRecord?>
        >
    with $FutureModifier<PhrRecord?>, $FutureProvider<PhrRecord?> {
  /// Retrieves a health record by ID.
  PhrRecordByIdProvider._({
    required PhrRecordByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'phrRecordByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$phrRecordByIdHash();

  @override
  String toString() {
    return r'phrRecordByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PhrRecord?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<PhrRecord?> create(Ref ref) {
    final argument = this.argument as String;
    return phrRecordById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PhrRecordByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$phrRecordByIdHash() => r'08a4c28150c8706ea896d1efe1cec593faed2f5e';

/// Retrieves a health record by ID.

final class PhrRecordByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<PhrRecord?>, String> {
  PhrRecordByIdFamily._()
    : super(
        retry: null,
        name: r'phrRecordByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Retrieves a health record by ID.

  PhrRecordByIdProvider call(String id) =>
      PhrRecordByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'phrRecordByIdProvider';
}

/// Watches records belonging to a specific category.

@ProviderFor(phrRecordsByCategory)
final phrRecordsByCategoryProvider = PhrRecordsByCategoryFamily._();

/// Watches records belonging to a specific category.

final class PhrRecordsByCategoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PhrRecord>>,
          List<PhrRecord>,
          Stream<List<PhrRecord>>
        >
    with $FutureModifier<List<PhrRecord>>, $StreamProvider<List<PhrRecord>> {
  /// Watches records belonging to a specific category.
  PhrRecordsByCategoryProvider._({
    required PhrRecordsByCategoryFamily super.from,
    required PhrRecordCategory super.argument,
  }) : super(
         retry: null,
         name: r'phrRecordsByCategoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$phrRecordsByCategoryHash();

  @override
  String toString() {
    return r'phrRecordsByCategoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<PhrRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PhrRecord>> create(Ref ref) {
    final argument = this.argument as PhrRecordCategory;
    return phrRecordsByCategory(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PhrRecordsByCategoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$phrRecordsByCategoryHash() =>
    r'994c0ac8489f7b6ce30519c063cc9ebb979c89ce';

/// Watches records belonging to a specific category.

final class PhrRecordsByCategoryFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<PhrRecord>>, PhrRecordCategory> {
  PhrRecordsByCategoryFamily._()
    : super(
        retry: null,
        name: r'phrRecordsByCategoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watches records belonging to a specific category.

  PhrRecordsByCategoryProvider call(PhrRecordCategory category) =>
      PhrRecordsByCategoryProvider._(argument: category, from: this);

  @override
  String toString() => r'phrRecordsByCategoryProvider';
}
