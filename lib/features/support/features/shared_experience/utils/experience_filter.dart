import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/shared_experience.dart';

/// The topic chip currently applied. Pure and easy to test.
class ExperienceFilter {
  const ExperienceFilter({this.category});

  final ExperienceCategory? category;

  bool get isActive => category != null;

  /// Newest first, limited to the chosen topic.
  List<SharedExperience> apply(List<SharedExperience> experiences) {
    return experiences
        .where((e) => category == null || e.category == category)
        .toList()
      ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
  }
}
