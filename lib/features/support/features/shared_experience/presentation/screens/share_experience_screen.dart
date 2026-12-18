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
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShareExperienceScreen extends ConsumerStatefulWidget {
  const ShareExperienceScreen({super.key, this.existing});

  final ExperienceSubmission? existing;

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
    final l10n = AppLocalizations.of(context)!;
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
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(
        title: widget.existing == null
            ? l10n.experienceFormShareTitle
            : l10n.experienceFormEditTitle,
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
              Text(l10n.experienceFormIntro, style: context.text.headlineSmall),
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
                      l10n.experienceFormPrivacyNote,
                      style: context.text.bodySmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.group),
              ExperienceFormSection(
                label: l10n.experienceFormTitleLabel,
                child: TextFormField(
                  controller: _titleController,
                  maxLength: kExperienceTitleMax,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: l10n.experienceFormTitleHint,
                  ),
                  validator: (value) => value == null || value.trim().length < 3
                      ? l10n.experienceFormTitleError
                      : null,
                ),
              ),
              ExperienceFormSection(
                label: l10n.experienceFormTopicLabel,
                hint: l10n.experienceFormTopicHint,
                child: ExperienceCategoryField(
                  selected: _category,
                  errorText: _showCategoryError
                      ? l10n.experienceFormTopicError
                      : null,
                  onSelected: (category) => setState(() {
                    _category = category;
                    _showCategoryError = false;
                  }),
                ),
              ),
              ExperienceFormSection(
                label: l10n.experienceFormStoryLabel,
                hint: l10n.experienceFormStoryHint,
                child: TextFormField(
                  controller: _storyController,
                  minLines: 8,
                  maxLines: null,
                  maxLength: kExperienceStoryMax,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: l10n.experienceFormStoryPlaceholder,
                    alignLabelWithHint: true,
                  ),
                  validator: (value) =>
                      value == null || value.trim().length < kExperienceStoryMin
                      ? l10n.experienceFormStoryError(kExperienceStoryMin)
                      : null,
                ),
              ),
              ExperienceFormSection(
                label: l10n.experienceFormAttributionLabel,
                child: ExperienceAttributionField(
                  attribution: _attribution,
                  nameController: _nameController,
                  onChanged: (attribution) =>
                      setState(() => _attribution = attribution),
                ),
              ),
              FilledButton(
                onPressed: _continue,
                child: Text(l10n.experienceFormReviewButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
