
import 'package:bloom/features/support/features/shared_experiences/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experiences/data/models/shared_experience.dart';

abstract interface class SharedExperienceRepository {
  Future<void> cacheExperience(SharedExperience experience);

  Future<void> cacheExperiences(List<SharedExperience> experiences);

  Future<SharedExperience?> getExperienceById(String id);

  Future<List<SharedExperience>> getAllExperiences();

  Future<List<SharedExperience>> getExperiencesByCategory(
    ExperienceCategory category,
  );

  Stream<List<SharedExperience>> watchAllExperiences();

  Future<bool> deleteExperience(String id);
}
