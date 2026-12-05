// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_experience_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SharedExperienceController)
final sharedExperienceControllerProvider =
    SharedExperienceControllerProvider._();

final class SharedExperienceControllerProvider
    extends $AsyncNotifierProvider<SharedExperienceController, void> {
  SharedExperienceControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedExperienceControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedExperienceControllerHash();

  @$internal
  @override
  SharedExperienceController create() => SharedExperienceController();
}

String _$sharedExperienceControllerHash() =>
    r'8764a245dcb57580e4e66a01e6f728ceaeb8ed1e';

abstract class _$SharedExperienceController extends $AsyncNotifier<void> {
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
