// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(journalLocalDataSource)
final journalLocalDataSourceProvider = JournalLocalDataSourceProvider._();

final class JournalLocalDataSourceProvider
    extends
        $FunctionalProvider<
          JournalLocalDataSource,
          JournalLocalDataSource,
          JournalLocalDataSource
        >
    with $Provider<JournalLocalDataSource> {
  JournalLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'journalLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$journalLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<JournalLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  JournalLocalDataSource create(Ref ref) {
    return journalLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(JournalLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<JournalLocalDataSource>(value),
    );
  }
}

String _$journalLocalDataSourceHash() =>
    r'27d78623f229f3168f8f91cf6689273eeb555848';

@ProviderFor(journalRepository)
final journalRepositoryProvider = JournalRepositoryProvider._();

final class JournalRepositoryProvider
    extends
        $FunctionalProvider<
          JournalRepository,
          JournalRepository,
          JournalRepository
        >
    with $Provider<JournalRepository> {
  JournalRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'journalRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$journalRepositoryHash();

  @$internal
  @override
  $ProviderElement<JournalRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  JournalRepository create(Ref ref) {
    return journalRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(JournalRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<JournalRepository>(value),
    );
  }
}

String _$journalRepositoryHash() => r'f310b4b1c20bb12b4fe76bb99af509bd68a37d19';

@ProviderFor(journalEntries)
final journalEntriesProvider = JournalEntriesProvider._();

final class JournalEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<JournalEntry>>,
          List<JournalEntry>,
          Stream<List<JournalEntry>>
        >
    with
        $FutureModifier<List<JournalEntry>>,
        $StreamProvider<List<JournalEntry>> {
  JournalEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'journalEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$journalEntriesHash();

  @$internal
  @override
  $StreamProviderElement<List<JournalEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<JournalEntry>> create(Ref ref) {
    return journalEntries(ref);
  }
}

String _$journalEntriesHash() => r'c5a611457c108c4541a09f2f51b270acaf610885';

@ProviderFor(journalEntry)
final journalEntryProvider = JournalEntryFamily._();

final class JournalEntryProvider
    extends
        $FunctionalProvider<
          AsyncValue<JournalEntry?>,
          JournalEntry?,
          FutureOr<JournalEntry?>
        >
    with $FutureModifier<JournalEntry?>, $FutureProvider<JournalEntry?> {
  JournalEntryProvider._({
    required JournalEntryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'journalEntryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$journalEntryHash();

  @override
  String toString() {
    return r'journalEntryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<JournalEntry?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<JournalEntry?> create(Ref ref) {
    final argument = this.argument as String;
    return journalEntry(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is JournalEntryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$journalEntryHash() => r'09667a988a74517bc033a6ae827e6d21ec7bc6f2';

final class JournalEntryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<JournalEntry?>, String> {
  JournalEntryFamily._()
    : super(
        retry: null,
        name: r'journalEntryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  JournalEntryProvider call(String id) =>
      JournalEntryProvider._(argument: id, from: this);

  @override
  String toString() => r'journalEntryProvider';
}
