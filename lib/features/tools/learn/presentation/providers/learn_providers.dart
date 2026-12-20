import 'package:bloom/core/models/app_language.dart';
import 'package:bloom/core/providers/app_language_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/asset_learn_content_data_source.dart';
import '../../data/datasources/learn_content_data_source.dart';
import '../../data/repositories/learn_repository_impl.dart';
import '../../domain/models/learn_content_type.dart';
import '../../domain/models/learn_entry.dart';
import '../../domain/repositories/learn_repository.dart';

final learnContentDataSourceProvider = Provider<LearnContentDataSource>((ref) {
  final language =
      ref.watch(appLanguageControllerProvider).value ?? AppLanguage.english;

  final assetPath = switch (language) {
    AppLanguage.english =>
      'lib/features/tools/learn/data/contents/learn_content.json',
    AppLanguage.french =>
      'lib/features/tools/learn/data/contents/learn_content_fr.json',
    AppLanguage.spanish =>
      'lib/features/tools/learn/data/contents/learn_content_es.json',
  };

  return AssetLearnContentDataSource(assetPath: assetPath);
});

final learnRepositoryProvider = Provider<LearnRepository>((ref) {
  return LearnRepositoryImpl(ref.watch(learnContentDataSourceProvider));
});

final learnAllEntriesProvider = FutureProvider<List<LearnEntry>>((ref) {
  return ref.watch(learnRepositoryProvider).getAllEntries();
});

final learnToolGuidesProvider = FutureProvider<List<LearnEntry>>((ref) {
  return ref
      .watch(learnRepositoryProvider)
      .getEntriesByType(LearnContentType.toolGuide);
});

final learnGlossaryProvider = FutureProvider<List<LearnEntry>>((ref) {
  return ref
      .watch(learnRepositoryProvider)
      .getEntriesByType(LearnContentType.glossary);
});

final learnEntryByIdProvider =
    FutureProvider.family<LearnEntry?, String>((ref, id) {
  return ref.watch(learnRepositoryProvider).getEntryById(id);
});

final learnSearchProvider =
    FutureProvider.family<List<LearnEntry>, String>((ref, query) {
  return ref.watch(learnRepositoryProvider).search(query);
});

final learnGlossaryInitialProvider =
    FutureProvider.family<List<LearnEntry>, String>((ref, initial) {
  return ref
      .watch(learnRepositoryProvider)
      .getGlossaryEntriesByInitial(initial);
});