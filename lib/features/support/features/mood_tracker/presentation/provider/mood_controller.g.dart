// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mood_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MoodController)
final moodControllerProvider = MoodControllerProvider._();

final class MoodControllerProvider
    extends $AsyncNotifierProvider<MoodController, void> {
  MoodControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'moodControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$moodControllerHash();

  @$internal
  @override
  MoodController create() => MoodController();
}

String _$moodControllerHash() => r'b55dc2360ffe9532b5d09f7081d1c633a1654c59';

abstract class _$MoodController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
