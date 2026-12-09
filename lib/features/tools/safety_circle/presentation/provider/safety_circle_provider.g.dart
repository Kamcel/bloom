// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'safety_circle_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(safetyCircleDao)
final safetyCircleDaoProvider = SafetyCircleDaoProvider._();

final class SafetyCircleDaoProvider
    extends
        $FunctionalProvider<SafetyCircleDao, SafetyCircleDao, SafetyCircleDao>
    with $Provider<SafetyCircleDao> {
  SafetyCircleDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'safetyCircleDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$safetyCircleDaoHash();

  @$internal
  @override
  $ProviderElement<SafetyCircleDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SafetyCircleDao create(Ref ref) {
    return safetyCircleDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SafetyCircleDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SafetyCircleDao>(value),
    );
  }
}

String _$safetyCircleDaoHash() => r'e97e9e81f66d264282cda08d9baf9585909df1fb';

@ProviderFor(safetyCircleLocalDataSource)
final safetyCircleLocalDataSourceProvider =
    SafetyCircleLocalDataSourceProvider._();

final class SafetyCircleLocalDataSourceProvider
    extends
        $FunctionalProvider<
          SafetyCircleLocalDataSource,
          SafetyCircleLocalDataSource,
          SafetyCircleLocalDataSource
        >
    with $Provider<SafetyCircleLocalDataSource> {
  SafetyCircleLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'safetyCircleLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$safetyCircleLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<SafetyCircleLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SafetyCircleLocalDataSource create(Ref ref) {
    return safetyCircleLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SafetyCircleLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SafetyCircleLocalDataSource>(value),
    );
  }
}

String _$safetyCircleLocalDataSourceHash() =>
    r'8fd733acc01b7ec19a3b4f997627001ffd15e162';

@ProviderFor(safetyCircleRepository)
final safetyCircleRepositoryProvider = SafetyCircleRepositoryProvider._();

final class SafetyCircleRepositoryProvider
    extends
        $FunctionalProvider<
          SafetyCircleRepository,
          SafetyCircleRepository,
          SafetyCircleRepository
        >
    with $Provider<SafetyCircleRepository> {
  SafetyCircleRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'safetyCircleRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$safetyCircleRepositoryHash();

  @$internal
  @override
  $ProviderElement<SafetyCircleRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SafetyCircleRepository create(Ref ref) {
    return safetyCircleRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SafetyCircleRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SafetyCircleRepository>(value),
    );
  }
}

String _$safetyCircleRepositoryHash() =>
    r'9bdc350656e873bbf5e5dfa53c4470530ecce20e';

/// Watches all five slots, including hidden entries by default.

@ProviderFor(safetyCircleContacts)
final safetyCircleContactsProvider = SafetyCircleContactsFamily._();

/// Watches all five slots, including hidden entries by default.

final class SafetyCircleContactsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SafetyCircleContact>>,
          List<SafetyCircleContact>,
          Stream<List<SafetyCircleContact>>
        >
    with
        $FutureModifier<List<SafetyCircleContact>>,
        $StreamProvider<List<SafetyCircleContact>> {
  /// Watches all five slots, including hidden entries by default.
  SafetyCircleContactsProvider._({
    required SafetyCircleContactsFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'safetyCircleContactsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$safetyCircleContactsHash();

  @override
  String toString() {
    return r'safetyCircleContactsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<SafetyCircleContact>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<SafetyCircleContact>> create(Ref ref) {
    final argument = this.argument as bool;
    return safetyCircleContacts(ref, includeHidden: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SafetyCircleContactsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$safetyCircleContactsHash() =>
    r'f2361708597c260163ce446e92a8ddff592db99a';

/// Watches all five slots, including hidden entries by default.

final class SafetyCircleContactsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<SafetyCircleContact>>, bool> {
  SafetyCircleContactsFamily._()
    : super(
        retry: null,
        name: r'safetyCircleContactsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watches all five slots, including hidden entries by default.

  SafetyCircleContactsProvider call({bool includeHidden = true}) =>
      SafetyCircleContactsProvider._(argument: includeHidden, from: this);

  @override
  String toString() => r'safetyCircleContactsProvider';
}

@ProviderFor(safetyCircleContactById)
final safetyCircleContactByIdProvider = SafetyCircleContactByIdFamily._();

final class SafetyCircleContactByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<SafetyCircleContact?>,
          SafetyCircleContact?,
          FutureOr<SafetyCircleContact?>
        >
    with
        $FutureModifier<SafetyCircleContact?>,
        $FutureProvider<SafetyCircleContact?> {
  SafetyCircleContactByIdProvider._({
    required SafetyCircleContactByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'safetyCircleContactByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$safetyCircleContactByIdHash();

  @override
  String toString() {
    return r'safetyCircleContactByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<SafetyCircleContact?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SafetyCircleContact?> create(Ref ref) {
    final argument = this.argument as String;
    return safetyCircleContactById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SafetyCircleContactByIdProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$safetyCircleContactByIdHash() =>
    r'643f8fcebffd7584d6edf5347b1e7bc085a3abab';

final class SafetyCircleContactByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<SafetyCircleContact?>, String> {
  SafetyCircleContactByIdFamily._()
    : super(
        retry: null,
        name: r'safetyCircleContactByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SafetyCircleContactByIdProvider call(String id) =>
      SafetyCircleContactByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'safetyCircleContactByIdProvider';
}

@ProviderFor(safetyCircleContactBySlot)
final safetyCircleContactBySlotProvider = SafetyCircleContactBySlotFamily._();

final class SafetyCircleContactBySlotProvider
    extends
        $FunctionalProvider<
          AsyncValue<SafetyCircleContact?>,
          SafetyCircleContact?,
          FutureOr<SafetyCircleContact?>
        >
    with
        $FutureModifier<SafetyCircleContact?>,
        $FutureProvider<SafetyCircleContact?> {
  SafetyCircleContactBySlotProvider._({
    required SafetyCircleContactBySlotFamily super.from,
    required SafetyCircleSlot super.argument,
  }) : super(
         retry: null,
         name: r'safetyCircleContactBySlotProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$safetyCircleContactBySlotHash();

  @override
  String toString() {
    return r'safetyCircleContactBySlotProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<SafetyCircleContact?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SafetyCircleContact?> create(Ref ref) {
    final argument = this.argument as SafetyCircleSlot;
    return safetyCircleContactBySlot(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SafetyCircleContactBySlotProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$safetyCircleContactBySlotHash() =>
    r'22e83fa53d34e9c6d53481d6fe5836a871caa1fc';

final class SafetyCircleContactBySlotFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<SafetyCircleContact?>,
          SafetyCircleSlot
        > {
  SafetyCircleContactBySlotFamily._()
    : super(
        retry: null,
        name: r'safetyCircleContactBySlotProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SafetyCircleContactBySlotProvider call(SafetyCircleSlot slot) =>
      SafetyCircleContactBySlotProvider._(argument: slot, from: this);

  @override
  String toString() => r'safetyCircleContactBySlotProvider';
}
