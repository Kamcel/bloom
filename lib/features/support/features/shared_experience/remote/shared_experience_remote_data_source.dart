import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/shared_experience.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class SharedExperienceRemoteDataSource {
  Future<List<SharedExperience>> fetchAllExperiences();

  Future<List<SharedExperience>> fetchExperiencesByCategory(
    ExperienceCategory category,
  );
}

class SharedExperienceRemoteDataSourceImpl
    implements SharedExperienceRemoteDataSource {
  SharedExperienceRemoteDataSourceImpl(this._client);

  final SupabaseClient _client;

  @override
  Future<List<SharedExperience>> fetchAllExperiences() async {
    final response = await _client
        .from('shared_experiences')
        .select()
        .order('published_at', ascending: false);

    return response.map(_toModel).toList();
  }

  @override
  Future<List<SharedExperience>> fetchExperiencesByCategory(
    ExperienceCategory category,
  ) async {
    final response = await _client
        .from('shared_experiences')
        .select()
        .eq('category', category.name)
        .order('published_at', ascending: false);

    return response.map(_toModel).toList();
  }

  SharedExperience _toModel(Map<String, dynamic> data) {
    final rawTags = data['tags'] as List<dynamic>? ?? [];

    return SharedExperience(
      id: data['id'] as String,
      title: data['title'] as String,
      story: data['story'] as String,
      category: ExperienceCategory.values.byName(data['category'] as String),
      attribution: ExperienceAttribution.values.byName(
        data['attribution'] as String,
      ),
      displayName: data['display_name'] as String?,
      tags: rawTags.whereType<String>().toList(),
      publishedAt: DateTime.parse(data['published_at'] as String).toLocal(),
      updatedAt: DateTime.parse(data['updated_at'] as String).toLocal(),
    );
  }
}
