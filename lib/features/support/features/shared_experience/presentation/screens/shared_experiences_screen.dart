import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/shared_experience.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/controllers/shared_experience_controller.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/experience_sync.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/shared_experience_provider.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/experience_detail_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/my_experience_screen.dart';

import 'package:bloom/features/support/features/shared_experience/presentation/screens/share_experience_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/share_experience_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_category_filters.dart';

import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_error_view.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_list.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_loading_view.dart';
import 'package:bloom/features/support/features/shared_experience/utils/experience_filter.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Owns the topic filter and the refresh, and picks which state to show.
/// The list always reads the local cache, so it works offline; a refresh
/// quietly tops the cache up from the server.
class SharedExperiencesScreen extends ConsumerStatefulWidget {
  const SharedExperiencesScreen({super.key});

  @override
  ConsumerState<SharedExperiencesScreen> createState() =>
      _SharedExperiencesScreenState();
}

class _SharedExperiencesScreenState
    extends ConsumerState<SharedExperiencesScreen> {
  ExperienceFilter _filter = const ExperienceFilter();

  @override
  void initState() {
    super.initState();
    // Top up the cache once on open. Failing (offline) is fine and silent.
    WidgetsBinding.instance.addPostFrameCallback((_) => _sync(silent: true));
  }

  Future<void> _sync({required bool silent}) async {
    try {
      await syncSharedExperiences(ref);
    } catch (_) {
      if (silent || !mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Couldn’t refresh just now. Showing the stories saved on this device.',
          ),
        ),
      );
    }
  }

  void _openStory(SharedExperience experience) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ExperienceDetailScreen(experience: experience),
      ),
    );
  }

  void _openMyStories() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const MyExperiencesScreen()));
  }

  void _share() => ShareExperienceScreen.open(context);

  @override
  Widget build(BuildContext context) {
    final experiencesAsync = ref.watch(sharedExperiencesProvider);

    // Keeps the auto-dispose controller alive while a refresh is running.
    ref.watch(sharedExperienceControllerProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Shared experiences',
        actions: [
          IconButton(
            tooltip: 'My stories',
            onPressed: _openMyStories,
            icon: const Icon(Icons.auto_stories_outlined),
          ),
        ],
        showBack: true,
        showSkip: false,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _share,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Share your story'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppInsets.screenHorizontal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.tight),
              Text(
                'Real stories from women on the same journey.',
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.standard),
              ExperienceCategoryFilters(
                selected: _filter.category,
                onChanged: (ExperienceCategory? category) => setState(
                  () => _filter = ExperienceFilter(category: category),
                ),
              ),
              const SizedBox(height: AppSpacing.group),
              Expanded(
                child: experiencesAsync.when(
                  loading: () => const ExperienceLoadingView(),
                  error: (error, stackTrace) => ExperienceErrorView(
                    onRetry: () => ref.invalidate(sharedExperiencesProvider),
                  ),
                  data: (experiences) {
                    final filtered = _filter.apply(experiences);

                    if (filtered.isEmpty) {
                      return const AppEmptyView(
                        title: 'No Experiences Found',
                        message: 'Check back later for more stories from the community.',
                      );
                    }

                    return ExperienceList(
                      experiences: filtered,
                      onOpen: _openStory,
                      onRefresh: () => _sync(silent: false),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
