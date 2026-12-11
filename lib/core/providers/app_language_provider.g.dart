// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_language_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The saved language preference, read from and written to `SettingsDao`.
///
/// This only stores the choice. Nothing in Bloom is translated yet, so
/// changing it doesn't change any text. When translations arrive, the app
/// root can watch this to set the locale.

@ProviderFor(AppLanguageController)
final appLanguageControllerProvider = AppLanguageControllerProvider._();

/// The saved language preference, read from and written to `SettingsDao`.
///
/// This only stores the choice. Nothing in Bloom is translated yet, so
/// changing it doesn't change any text. When translations arrive, the app
/// root can watch this to set the locale.
final class AppLanguageControllerProvider
    extends $AsyncNotifierProvider<AppLanguageController, AppLanguage> {
  /// The saved language preference, read from and written to `SettingsDao`.
  ///
  /// This only stores the choice. Nothing in Bloom is translated yet, so
  /// changing it doesn't change any text. When translations arrive, the app
  /// root can watch this to set the locale.
  AppLanguageControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLanguageControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLanguageControllerHash();

  @$internal
  @override
  AppLanguageController create() => AppLanguageController();
}

String _$appLanguageControllerHash() =>
    r'4799ebf7459a2907d68ee8f8c95c96806dbdae94';

/// The saved language preference, read from and written to `SettingsDao`.
///
/// This only stores the choice. Nothing in Bloom is translated yet, so
/// changing it doesn't change any text. When translations arrive, the app
/// root can watch this to set the locale.

abstract class _$AppLanguageController extends $AsyncNotifier<AppLanguage> {
  FutureOr<AppLanguage> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AppLanguage>, AppLanguage>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AppLanguage>, AppLanguage>,
              AsyncValue<AppLanguage>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
