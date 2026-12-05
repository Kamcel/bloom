// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'experience_submission_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ExperienceSubmissionController)
final experienceSubmissionControllerProvider =
    ExperienceSubmissionControllerProvider._();

final class ExperienceSubmissionControllerProvider
    extends $AsyncNotifierProvider<ExperienceSubmissionController, void> {
  ExperienceSubmissionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'experienceSubmissionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$experienceSubmissionControllerHash();

  @$internal
  @override
  ExperienceSubmissionController create() => ExperienceSubmissionController();
}

String _$experienceSubmissionControllerHash() =>
    r'539fd144f5d2ec6f323787f67aa869cf1a8e87ec';

abstract class _$ExperienceSubmissionController extends $AsyncNotifier<void> {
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
