// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mood_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(moodLocalDataSource)
final moodLocalDataSourceProvider = MoodLocalDataSourceProvider._();

final class MoodLocalDataSourceProvider
    extends
        $FunctionalProvider<
          MoodLocalDataSource,
          MoodLocalDataSource,
          MoodLocalDataSource
        >
    with $Provider<MoodLocalDataSource> {
  MoodLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'moodLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$moodLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<MoodLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MoodLocalDataSource create(Ref ref) {
    return moodLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MoodLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MoodLocalDataSource>(value),
    );
  }
}

String _$moodLocalDataSourceHash() =>
    r'e7c36d02dd9ef76dcc40a1a6c5100702cff33332';

@ProviderFor(moodRepository)
final moodRepositoryProvider = MoodRepositoryProvider._();

final class MoodRepositoryProvider
    extends $FunctionalProvider<MoodRepository, MoodRepository, MoodRepository>
    with $Provider<MoodRepository> {
  MoodRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'moodRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$moodRepositoryHash();

  @$internal
  @override
  $ProviderElement<MoodRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MoodRepository create(Ref ref) {
    return moodRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MoodRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MoodRepository>(value),
    );
  }
}

String _$moodRepositoryHash() => r'9da3210a21c11c31fe1c2562343fa2891680a462';

/// Watches the complete mood history.

@ProviderFor(moodEntries)
final moodEntriesProvider = MoodEntriesProvider._();

/// Watches the complete mood history.

final class MoodEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MoodEntry>>,
          List<MoodEntry>,
          Stream<List<MoodEntry>>
        >
    with $FutureModifier<List<MoodEntry>>, $StreamProvider<List<MoodEntry>> {
  /// Watches the complete mood history.
  MoodEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'moodEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$moodEntriesHash();

  @$internal
  @override
  $StreamProviderElement<List<MoodEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<MoodEntry>> create(Ref ref) {
    return moodEntries(ref);
  }
}

String _$moodEntriesHash() => r'7d1c50f7e82d9bae29645cd9cc72e991b8dd331f';

/// Retrieves a mother's mood entry for a specific date.

@ProviderFor(moodEntryByDate)
final moodEntryByDateProvider = MoodEntryByDateFamily._();

/// Retrieves a mother's mood entry for a specific date.

final class MoodEntryByDateProvider
    extends
        $FunctionalProvider<
          AsyncValue<MoodEntry?>,
          MoodEntry?,
          FutureOr<MoodEntry?>
        >
    with $FutureModifier<MoodEntry?>, $FutureProvider<MoodEntry?> {
  /// Retrieves a mother's mood entry for a specific date.
  MoodEntryByDateProvider._({
    required MoodEntryByDateFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'moodEntryByDateProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$moodEntryByDateHash();

  @override
  String toString() {
    return r'moodEntryByDateProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MoodEntry?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<MoodEntry?> create(Ref ref) {
    final argument = this.argument as String;
    return moodEntryByDate(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MoodEntryByDateProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$moodEntryByDateHash() => r'9da407995ebca143c26c6e9f36b37622f891ccbd';

/// Retrieves a mother's mood entry for a specific date.

final class MoodEntryByDateFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MoodEntry?>, String> {
  MoodEntryByDateFamily._()
    : super(
        retry: null,
        name: r'moodEntryByDateProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Retrieves a mother's mood entry for a specific date.

  MoodEntryByDateProvider call(String date) =>
      MoodEntryByDateProvider._(argument: date, from: this);

  @override
  String toString() => r'moodEntryByDateProvider';
}
