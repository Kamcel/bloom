import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_status.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_sync_status.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/controllers/experience_submission_controller.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/experience_sync.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/shared_experience_provider.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/experience_submitted_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_consent_tile.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_preview_card.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_share_info_card.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_submission_builder.dart';
import 'package:bloom/features/support/features/shared_experience/route/experience_navigation.dart';

import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExperienceReviewScreen extends ConsumerStatefulWidget {
  const ExperienceReviewScreen({
    super.key,
    required this.submission,
    required this.isExisting,
  });

  final ExperienceSubmission submission;
  final bool isExisting;

  static Future<void> open(
    BuildContext context, {
    required ExperienceSubmission submission,
    required bool isExisting,
  }) {
    return Navigator.of(context).push(
      experienceFlowRoute(
        ExperienceReviewScreen(submission: submission, isExisting: isExisting),
      ),
    );
  }

  @override
  ConsumerState<ExperienceReviewScreen> createState() =>
      _ExperienceReviewScreenState();
}

class _ExperienceReviewScreenState
    extends ConsumerState<ExperienceReviewScreen> {
  bool _consent = false;
  bool _busy = false;

  Future<void> _submit() async {
    setState(() => _busy = true);

    try {
      final notifier = ref.read(
        experienceSubmissionControllerProvider.notifier,
      );
      final repository = ref.read(experienceSubmissionRepositoryProvider);

      final consented = withConsent(widget.submission).copyWith(
        moderationStatus: ExperienceModerationStatus.pending,
        syncStatus: ExperienceSyncStatus.pending,
        updatedAt: DateTime.now(),
      );

      if (widget.isExisting) {
        await notifier.updateSubmission(consented);
      } else {
        await notifier.submitForReview(consented);
      }

      await syncPendingExperienceSubmissions(ref);

      final saved = await repository.getSubmissionById(consented.id);
      final isWaitingToSync = saved?.syncStatus != ExperienceSyncStatus.synced;

      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        experienceFlowRoute(
          ExperienceSubmittedScreen(isWaitingToSync: isWaitingToSync),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      _tell(AppLocalizations.of(context)!.experienceReviewSubmitError);
    }
  }

  Future<void> _saveDraft() async {
    setState(() => _busy = true);

    try {
      final notifier = ref.read(
        experienceSubmissionControllerProvider.notifier,
      );

      if (widget.isExisting) {
        await notifier.updateSubmission(widget.submission);
      } else {
        await notifier.saveDraft(widget.submission);
      }

      if (!mounted) return;

      _tell(AppLocalizations.of(context)!.experienceReviewDraftSaved);
      closeExperienceFlow(context);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busy = false);
      _tell(AppLocalizations.of(context)!.experienceReviewDraftError);
    }
  }

  void _tell(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final submission = widget.submission;

    ref.watch(experienceSubmissionControllerProvider);

    final nameShownAs =
        submission.attribution == ExperienceAttribution.anonymous
        ? l10n.experienceAttributionAnonymous
        : (submission.displayName?.trim().isNotEmpty == true
              ? submission.displayName!.trim()
              : l10n.experienceAttributionNamed);

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.experienceReviewTitle,
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppInsets.screenHorizontal,
            AppSpacing.standard,
            AppInsets.screenHorizontal,
            AppSpacing.breathing,
          ),
          children: [
            Text(l10n.experienceReviewIntro, style: context.text.headlineSmall),
            const SizedBox(height: AppSpacing.standard),
            ExperiencePreviewCard(submission: submission),
            const SizedBox(height: AppSpacing.standard),
            ExperienceShareInfoCard(nameShownAs: nameShownAs),
            const SizedBox(height: AppSpacing.group),
            ExperienceConsentTile(
              value: _consent,
              onChanged: (value) => setState(() => _consent = value),
            ),
            const SizedBox(height: AppSpacing.group),
            FilledButton(
              onPressed: _consent && !_busy ? _submit : null,
              child: _busy
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.experienceReviewSubmit),
            ),
            const SizedBox(height: AppSpacing.tight),
            OutlinedButton(
              onPressed: _busy ? null : _saveDraft,
              child: Text(l10n.experienceReviewSaveDraft),
            ),
            Center(
              child: TextButton(
                onPressed: _busy ? null : () => Navigator.of(context).pop(),
                child: Text(l10n.experienceReviewKeepEditing),
              ),
            ),
            Text(
              l10n.experienceReviewDraftNote,
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
