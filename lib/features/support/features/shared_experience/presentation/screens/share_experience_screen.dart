import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/auth/presentation/providers/auth_providers.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/experience_review_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_attribution_field.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_category_field.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_form_section.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_submission_builder.dart';
import 'package:bloom/features/support/features/shared_experience/route/experience_navigation.dart';
import 'package:bloom/features/support/features/shared_experience/utils/experience_constants.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Step 1 of 2: write the story. Nothing is saved or shared here.
class ShareExperienceScreen extends ConsumerStatefulWidget {
  const ShareExperienceScreen({super.key, this.existing});

  /// A saved draft being edited. Null when writing a new story.
  final ExperienceSubmission? existing;

  /// Opens the screen as the start of the share flow.
  static Future<void> open(
    BuildContext context, {
    ExperienceSubmission? existing,
  }) {
    return Navigator.of(context)
        .push(experienceFlowRoute(ShareExperienceScreen(existing: existing)));
  }

  @override
  ConsumerState<ShareExperienceScreen> createState() =>
      _ShareExperienceScreenState();
}

class _ShareExperienceScreenState extends ConsumerState<ShareExperienceScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _storyController;
  late final TextEditingController _nameController;

  ExperienceCategory? _category;
  late ExperienceAttribution _attribution;
  bool _showCategoryError = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;

    _titleController = TextEditingController(text: existing?.title ?? '');
    _storyController = TextEditingController(text: existing?.story ?? '');
    _nameController = TextEditingController(text: existing?.displayName ?? '');
    _category = existing?.category;
    _attribution = existing?.attribution ?? ExperienceAttribution.anonymous;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _storyController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _continue() {
    final formValid = _formKey.currentState!.validate();
    final category = _category;

    setState(() => _showCategoryError = category == null);
    if (!formValid || category == null) return;

    final submission = buildSubmission(
      existing: widget.existing,
      title: _titleController.text,
      story: _storyController.text,
      category: category,
      attribution: _attribution,
      displayName: _nameController.text,
      authorId: ref.read(supabaseClientProvider).auth.currentUser?.id,
    );

    Navigator.of(context).push(
      experienceFlowRoute(
        ExperienceReviewScreen(
          submission: submission,
          isExisting: widget.existing != null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: widget.existing == null ? 'Share your story' : 'Edit your story',
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppInsets.screenHorizontal,
              AppSpacing.standard,
              AppInsets.screenHorizontal,
              AppSpacing.breathing,
            ),
            children: [
              Text(
                'Your experience might help another woman feel less alone.',
                style: context.text.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.tight),
              Row(
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    size: 16,
                    color: context.colors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.tight),
                  Expanded(
                    child: Text(
                      'Nothing is shared until you review it and give your consent on the next step.',
                      style: context.text.bodySmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.group),
              ExperienceFormSection(
                label: 'Title',
                child: TextFormField(
                  controller: _titleController,
                  maxLength: kExperienceTitleMax,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'Give your story a short title',
                  ),
                  validator: (value) => value == null || value.trim().length < 3
                      ? 'Add a short title.'
                      : null,
                ),
              ),
              ExperienceFormSection(
                label: 'Topic',
                hint: 'Choose the one that fits best.',
                child: ExperienceCategoryField(
                  selected: _category,
                  errorText: _showCategoryError
                      ? 'Please choose a topic.'
                      : null,
                  onSelected: (category) => setState(() {
                    _category = category;
                    _showCategoryError = false;
                  }),
                ),
              ),
              ExperienceFormSection(
                label: 'Your story',
                hint: 'Write as much or as little as you like. Please don’t include names, phone numbers or other details that could identify you or anyone else.',
                child: TextFormField(
                  controller: _storyController,
                  minLines: 8,
                  maxLines: null,
                  maxLength: kExperienceStoryMax,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'Start writing…',
                    alignLabelWithHint: true,
                  ),
                  validator: (value) =>
                      value == null || value.trim().length < kExperienceStoryMin
                      ? 'Your story needs a little more detail (at least $kExperienceStoryMin characters).'
                      : null,
                ),
              ),
              ExperienceFormSection(
                label: 'How should we show you?',
                child: ExperienceAttributionField(
                  attribution: _attribution,
                  nameController: _nameController,
                  onChanged: (attribution) =>
                      setState(() => _attribution = attribution),
                ),
              ),
              FilledButton(
                onPressed: _continue,
                child: const Text('Review before sharing'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
