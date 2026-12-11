import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/core/models/app_language.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_language_provider.g.dart';

/// The saved language preference, read from and written to `SettingsDao`.
///
/// This only stores the choice. Nothing in Bloom is translated yet, so
/// changing it doesn't change any text. When translations arrive, the app
/// root can watch this to set the locale.
@riverpod
class AppLanguageController extends _$AppLanguageController {
  @override
  Future<AppLanguage> build() {
    return ref.watch(appDatabaseProvider).settingsDao.getLanguage();
  }

  Future<void> setLanguage(AppLanguage language) async {
    await ref.read(appDatabaseProvider).settingsDao.upsertLanguage(language);
    state = AsyncData(language);
  }
}
