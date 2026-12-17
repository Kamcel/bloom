import 'package:bloom/core/router/routes.dart';
import 'package:bloom/features/support/features/calm_space/presentation/screens/calm_space_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/shared_experiences_screen.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PregnancySupportAssessmentScreen extends StatefulWidget {
  const PregnancySupportAssessmentScreen({super.key});

  @override
  State<PregnancySupportAssessmentScreen> createState() =>
      _PregnancySupportAssessmentScreenState();
}

class _PregnancySupportAssessmentScreenState
    extends State<PregnancySupportAssessmentScreen> {
  String? _immediateSafety;
  String? _selfHarmThoughts;

  final Set<String> _concerns = {};

  int _step = 0;

  static const List<String> _concernIds = [
    'emotions',
    'previousExperience',
    'bodyChanges',
    'relationships',
    'labourFear',
    'antenatalCare',
  ];

  void _continueFromSafety() {
    if (_immediateSafety == null || _selfHarmThoughts == null) return;

    final needsUrgentSupport =
        _immediateSafety != 'no' || _selfHarmThoughts != 'no';

    setState(() {
      _step = needsUrgentSupport ? 2 : 1;
    });
  }

  void _toggleConcern(String concern) {
    setState(() {
      if (_concerns.contains(concern)) {
        _concerns.remove(concern);
      } else {
        _concerns.add(concern);
      }
    });
  }

  void _openSharedExperiences() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SharedExperiencesScreen()));
  }

  void _openCalmSpace() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const CalmSpaceScreen()));
  }

  String _concernLabel(String id, AppLocalizations l10n) {
    return switch (id) {
      'emotions' => l10n.supportConcernEmotions,
      'previousExperience' => l10n.supportConcernPreviousExperience,
      'bodyChanges' => l10n.supportConcernBodyChanges,
      'relationships' => l10n.supportConcernRelationships,
      'labourFear' => l10n.supportConcernLabourFear,
      'antenatalCare' => l10n.supportConcernAntenatalCare,
      _ => id,
    };
  }

  Widget _safetyQuestion({
    required String title,
    required String? value,
    required ValueChanged<String> onChanged,
    required AppLocalizations l10n,
  }) {
    final answers = <String, String>{
      'yes': l10n.supportAnswerYes,
      'no': l10n.supportAnswerNo,
      'unsure': l10n.supportAnswerNotSure,
    };

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: answers.entries.map((answer) {
                return ChoiceChip(
                  label: Text(answer.value),
                  selected: value == answer.key,
                  onSelected: (_) => onChanged(answer.key),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSafetyStep(AppLocalizations l10n) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          l10n.supportBeforeBegin,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(l10n.supportSafetyIntro),
        const SizedBox(height: 24),
        _safetyQuestion(
          title: l10n.supportImmediateDangerQuestion,
          value: _immediateSafety,
          onChanged: (value) => setState(() => _immediateSafety = value),
          l10n: l10n,
        ),
        const SizedBox(height: 16),
        _safetyQuestion(
          title: l10n.supportSelfHarmQuestion,
          value: _selfHarmThoughts,
          onChanged: (value) => setState(() => _selfHarmThoughts = value),
          l10n: l10n,
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: _immediateSafety == null || _selfHarmThoughts == null
                ? null
                : _continueFromSafety,
            child: Text(l10n.supportContinue),
          ),
        ),
        const SizedBox(height: 12),
        Text(l10n.supportCrisisDisclaimer, textAlign: TextAlign.center),
      ],
    );
  }

  Widget _buildConcernsStep(AppLocalizations l10n) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          l10n.supportConcernsTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(l10n.supportConcernsIntro),
        const SizedBox(height: 20),
        ..._concernIds.map(
          (id) => CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _concerns.contains(id),
            title: Text(_concernLabel(id, l10n)),
            onChanged: (_) => _toggleConcern(id),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => setState(() => _step = 3),
            child: Text(l10n.supportContinue),
          ),
        ),
      ],
    );
  }

  Widget _buildUrgentSupportStep(AppLocalizations l10n) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Icon(Icons.favorite_rounded, size: 52, color: Colors.redAccent),
        const SizedBox(height: 20),
        Text(
          l10n.supportUrgentTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        Text(l10n.supportUrgentThanks),
        const SizedBox(height: 20),
        Text(
          l10n.supportUrgentInstructionsTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(l10n.supportUrgentInstructions),
        const SizedBox(height: 20),
        Text(l10n.supportUrgentTrustedPerson),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => context.push(Routes.safetyCircleScreen),
            child: Text(l10n.supportOpenCareCircle),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.supportCloseAssessment),
        ),
      ],
    );
  }

  Widget _buildRecommendationsStep(AppLocalizations l10n) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          l10n.supportRecommendationsTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(l10n.supportRecommendationsIntro),
        const SizedBox(height: 24),
        Card(
          child: ListTile(
            leading: const Icon(Icons.people_alt_outlined),
            title: Text(l10n.supportStoriesTitle),
            subtitle: Text(l10n.supportStoriesSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: _openSharedExperiences,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.spa_outlined),
            title: Text(l10n.supportCalmSpaceTitle),
            subtitle: Text(l10n.supportCalmSpaceSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: _openCalmSpace,
          ),
        ),
        const SizedBox(height: 24),
        Text(l10n.supportResourcesNote),
        const SizedBox(height: 24),
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.supportFinish),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.supportAssessmentAppBar),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_step == 1 || _step == 2 || _step == 3) {
              setState(() => _step = 0);
            } else {
              Navigator.of(context).pop();
            }
          },
        ),
      ),
      body: SafeArea(
        child: switch (_step) {
          0 => _buildSafetyStep(l10n),
          1 => _buildConcernsStep(l10n),
          2 => _buildUrgentSupportStep(l10n),
          _ => _buildRecommendationsStep(l10n),
        },
      ),
    );
  }
}
