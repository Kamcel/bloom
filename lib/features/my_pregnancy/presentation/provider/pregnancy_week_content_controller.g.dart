// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pregnancy_week_content_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PregnancyWeekContentController)
final pregnancyWeekContentControllerProvider =
    PregnancyWeekContentControllerProvider._();

final class PregnancyWeekContentControllerProvider
    extends
        $NotifierProvider<
          PregnancyWeekContentController,
          PregnancyWeekContentState
        > {
  PregnancyWeekContentControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pregnancyWeekContentControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pregnancyWeekContentControllerHash();

  @$internal
  @override
  PregnancyWeekContentController create() => PregnancyWeekContentController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PregnancyWeekContentState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PregnancyWeekContentState>(value),
    );
  }
}

String _$pregnancyWeekContentControllerHash() =>
    r'5fab09bba9da5fe7dba9c1c409fdbd396a2f4dcd';

abstract class _$PregnancyWeekContentController
    extends $Notifier<PregnancyWeekContentState> {
  PregnancyWeekContentState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<PregnancyWeekContentState, PregnancyWeekContentState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PregnancyWeekContentState, PregnancyWeekContentState>,
              PregnancyWeekContentState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
