import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'experience_category.dart';

part 'shared_experience.freezed.dart';

@freezed
abstract class SharedExperience with _$SharedExperience {
  const factory SharedExperience({
    required String id,
    required String title,
    required String story,
    required ExperienceCategory category,

    @Default(ExperienceAttribution.anonymous) ExperienceAttribution attribution,

    String? displayName,

    @Default([]) List<String> tags,

    required DateTime publishedAt,
    required DateTime updatedAt,
  }) = _SharedExperience;
}
