// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preparation_checklist_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(preparationChecklistDao)
final preparationChecklistDaoProvider = PreparationChecklistDaoProvider._();

final class PreparationChecklistDaoProvider
    extends
        $FunctionalProvider<
          PreparationChecklistDao,
          PreparationChecklistDao,
          PreparationChecklistDao
        >
    with $Provider<PreparationChecklistDao> {
  PreparationChecklistDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'preparationChecklistDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$preparationChecklistDaoHash();

  @$internal
  @override
  $ProviderElement<PreparationChecklistDao> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PreparationChecklistDao create(Ref ref) {
    return preparationChecklistDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PreparationChecklistDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PreparationChecklistDao>(value),
    );
  }
}

String _$preparationChecklistDaoHash() =>
    r'a5bfbbc972ec09c381ad9af9f964a73bd1d57328';

@ProviderFor(preparationChecklistLocalDataSource)
final preparationChecklistLocalDataSourceProvider =
    PreparationChecklistLocalDataSourceProvider._();

final class PreparationChecklistLocalDataSourceProvider
    extends
        $FunctionalProvider<
          PreparationChecklistLocalDataSource,
          PreparationChecklistLocalDataSource,
          PreparationChecklistLocalDataSource
        >
    with $Provider<PreparationChecklistLocalDataSource> {
  PreparationChecklistLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'preparationChecklistLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$preparationChecklistLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<PreparationChecklistLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PreparationChecklistLocalDataSource create(Ref ref) {
    return preparationChecklistLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PreparationChecklistLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PreparationChecklistLocalDataSource>(
        value,
      ),
    );
  }
}

String _$preparationChecklistLocalDataSourceHash() =>
    r'd89d5a4e699048becb421216ad2dd457d6765e3f';

@ProviderFor(preparationChecklistRepository)
final preparationChecklistRepositoryProvider =
    PreparationChecklistRepositoryProvider._();

final class PreparationChecklistRepositoryProvider
    extends
        $FunctionalProvider<
          PreparationChecklistRepository,
          PreparationChecklistRepository,
          PreparationChecklistRepository
        >
    with $Provider<PreparationChecklistRepository> {
  PreparationChecklistRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'preparationChecklistRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$preparationChecklistRepositoryHash();

  @$internal
  @override
  $ProviderElement<PreparationChecklistRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PreparationChecklistRepository create(Ref ref) {
    return preparationChecklistRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PreparationChecklistRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PreparationChecklistRepository>(
        value,
      ),
    );
  }
}

String _$preparationChecklistRepositoryHash() =>
    r'a76320f290c1606a10804d34ee6c8fc743cd0713';

@ProviderFor(preparationChecklistItems)
final preparationChecklistItemsProvider = PreparationChecklistItemsProvider._();

final class PreparationChecklistItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PreparationChecklistItem>>,
          List<PreparationChecklistItem>,
          Stream<List<PreparationChecklistItem>>
        >
    with
        $FutureModifier<List<PreparationChecklistItem>>,
        $StreamProvider<List<PreparationChecklistItem>> {
  PreparationChecklistItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'preparationChecklistItemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$preparationChecklistItemsHash();

  @$internal
  @override
  $StreamProviderElement<List<PreparationChecklistItem>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PreparationChecklistItem>> create(Ref ref) {
    return preparationChecklistItems(ref);
  }
}

String _$preparationChecklistItemsHash() =>
    r'e7cfe8075cd0a78eb20519b89660801db4c12472';

@ProviderFor(preparationChecklistItemsOnce)
final preparationChecklistItemsOnceProvider =
    PreparationChecklistItemsOnceProvider._();

final class PreparationChecklistItemsOnceProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PreparationChecklistItem>>,
          List<PreparationChecklistItem>,
          FutureOr<List<PreparationChecklistItem>>
        >
    with
        $FutureModifier<List<PreparationChecklistItem>>,
        $FutureProvider<List<PreparationChecklistItem>> {
  PreparationChecklistItemsOnceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'preparationChecklistItemsOnceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$preparationChecklistItemsOnceHash();

  @$internal
  @override
  $FutureProviderElement<List<PreparationChecklistItem>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PreparationChecklistItem>> create(Ref ref) {
    return preparationChecklistItemsOnce(ref);
  }
}

String _$preparationChecklistItemsOnceHash() =>
    r'578a2ab9bcb31253a4287cb60a9afc222439e5a9';
