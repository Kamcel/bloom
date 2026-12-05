
import 'dart:convert';

import 'package:bloom/core/database/data/daos/shared_experience_dao.dart';
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/features/support/features/shared_experiences/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experiences/data/models/shared_experience.dart';

import 'package:drift/drift.dart';

abstract interface class SharedExperienceLocalDataSource {
  Future<void> saveExperience(SharedExperience experience);

  Future<void> saveExperiences(List<SharedExperience> experiences);

  Future<SharedExperience?> getExperienceById(String id);

  Future<List<SharedExperience>> getAllExperiences();

  Future<List<SharedExperience>> getExperiencesByCategory(
    ExperienceCategory category,
  );

  Stream<List<SharedExperience>> watchAllExperiences();

  Future<bool> deleteExperience(String id);
}

class SharedExperienceLocalDataSourceImpl
    implements SharedExperienceLocalDataSource {
  SharedExperienceLocalDataSourceImpl(this._dao);

  final SharedExperienceDao _dao;

  @override
  Future<void> saveExperience(SharedExperience experience) {
    return _dao.upsertExperience(_toCompanion(experience));
  }

  @override
  Future<void> saveExperiences(
    List<SharedExperience> experiences,
  ) {
    final companions = experiences.map(_toCompanion).toList();

    return _dao.upsertExperiences(companions);
  }

  @override
  Future<SharedExperience?> getExperienceById(String id) async {
    final result = await _dao.getById(id);

    return result == null ? null : _toModel(result);
  }

  @override
  Future<List<SharedExperience>> getAllExperiences() async {
    final results = await _dao.getAll();

    return results.map(_toModel).toList();
  }

  @override
  Future<List<SharedExperience>> getExperiencesByCategory(
    ExperienceCategory category,
  ) async {
    final results = await _dao.getByCategory(category.name);

    return results.map(_toModel).toList();
  }

  @override
  Stream<List<SharedExperience>> watchAllExperiences() {
    return _dao.watchAll().map(
      (results) => results.map(_toModel).toList(),
    );
  }

  @override
  Future<bool> deleteExperience(String id) {
    return _dao.deleteById(id);
  }

  SharedExperiencesTableCompanion _toCompanion(
    SharedExperience experience,
  ) {
    return SharedExperiencesTableCompanion.insert(
      id: experience.id,
      title: experience.title,
      story: experience.story,
      category: experience.category,
      attribution: Value(experience.attribution),
      displayName: Value(experience.displayName),
      tagsJson: Value(jsonEncode(experience.tags)),
      publishedAt: experience.publishedAt,
      updatedAt: experience.updatedAt,
      cachedAt: DateTime.now(),
    );
  }

  SharedExperience _toModel(
    SharedExperiencesTableData data,
  ) {
    final decodedTags = jsonDecode(data.tagsJson);

    final tags = decodedTags is List
        ? decodedTags.whereType<String>().toList()
        : <String>[];

    return SharedExperience(
      id: data.id,
      title: data.title,
      story: data.story,
      category: data.category,
      attribution: data.attribution,
      displayName: data.displayName,
      tags: tags,
      publishedAt: data.publishedAt,
      updatedAt: data.updatedAt,
    );
  }
}
