
import 'package:bloom/features/support/features/shared_experiences/data/local/shared_experience_local_data_source.dart';
import 'package:bloom/features/support/features/shared_experiences/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experiences/data/models/shared_experience.dart';
import 'package:bloom/features/support/features/shared_experiences/data/repository/shared_experience_repository.dart';

class SharedExperienceRepositoryImplementation
    implements SharedExperienceRepository {
  const SharedExperienceRepositoryImplementation({
    required SharedExperienceLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final SharedExperienceLocalDataSource _localDataSource;

  @override
  Future<void> cacheExperience(SharedExperience experience) {
    return _localDataSource.saveExperience(experience);
  }

  @override
  Future<void> cacheExperiences(List<SharedExperience> experiences) {
    return _localDataSource.saveExperiences(experiences);
  }

  @override
  Future<SharedExperience?> getExperienceById(String id) {
    return _localDataSource.getExperienceById(id);
  }

  @override
  Future<List<SharedExperience>> getAllExperiences() {
    return _localDataSource.getAllExperiences();
  }

  @override
  Future<List<SharedExperience>> getExperiencesByCategory(
    ExperienceCategory category,
  ) {
    return _localDataSource.getExperiencesByCategory(category);
  }

  @override
  Stream<List<SharedExperience>> watchAllExperiences() {
    return _localDataSource.watchAllExperiences();
  }

  @override
  Future<bool> deleteExperience(String id) {
    return _localDataSource.deleteExperience(id);
  }
}
