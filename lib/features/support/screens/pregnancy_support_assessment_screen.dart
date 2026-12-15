
import 'package:bloom/features/support/features/calm_space/presentation/screens/calm_space_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/shared_experiences_screen.dart';
import 'package:bloom/core/router/routes.dart';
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

  static const List<String> _concernOptions = [
    'My emotions and mental wellbeing',
    'A previous difficult pregnancy or birth',
    'Changes in my body or physical symptoms',
    'My relationships or support system',
    'Fear or uncertainty about labour and birth',
    'Antenatal care and pregnancy information',
  ];

  void _continueFromSafety() {
    if (_immediateSafety == null || _selfHarmThoughts == null) return;

    final needsUrgentSupport =
        _immediateSafety != 'No' || _selfHarmThoughts != 'No';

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
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const SharedExperiencesScreen(),
      ),
    );
  }

  void _openCalmSpace() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const CalmSpaceScreen(),
      ),
    );
  }

  Widget _safetyQuestion({
    required String title,
    required String? value,
    required ValueChanged<String> onChanged,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ['Yes', 'No', 'Not sure'].map((answer) {
                return ChoiceChip(
                  label: Text(answer),
                  selected: value == answer,
                  onSelected: (_) => onChanged(answer),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSafetyStep() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Before we begin',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        const Text(
          'Your safety matters. We’ll ask two important questions first. '
          'Your answers help us guide you towards appropriate support.',
        ),
        const SizedBox(height: 24),
        _safetyQuestion(
          title: 'Are you in immediate danger or unable to keep yourself safe right now?',
          value: _immediateSafety,
          onChanged: (value) =>
              setState(() => _immediateSafety = value),
        ),
        const SizedBox(height: 16),
        _safetyQuestion(
          title: 'Have you had thoughts of harming yourself or wishing you were no longer here?',
          value: _selfHarmThoughts,
          onChanged: (value) =>
              setState(() => _selfHarmThoughts = value),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: _immediateSafety == null || _selfHarmThoughts == null
                ? null
                : _continueFromSafety,
            child: const Text('Continue'),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Bloom is a pregnancy companion, not an emergency or crisis service.',
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildConcernsStep() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'What has been weighing on you?',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        const Text(
          'Choose anything that feels relevant. There are no right or wrong answers.',
        ),
        const SizedBox(height: 20),
        ..._concernOptions.map(
          (concern) => CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _concerns.contains(concern),
            title: Text(concern),
            onChanged: (_) => _toggleConcern(concern),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => setState(() => _step = 3),
            child: const Text('Continue'),
          ),
        ),
      ],
    );
  }

  Widget _buildUrgentSupportStep() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Icon(
          Icons.favorite_rounded,
          size: 52,
          color: Colors.redAccent,
        ),
        const SizedBox(height: 20),
        Text(
          'You deserve support right now.',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        const Text(
          'Thank you for telling us. You do not have to manage this alone. '
          'Your safety is more important than completing this assessment.',
        ),
        const SizedBox(height: 20),
        const Text(
          'If you may harm yourself, cannot keep yourself safe, or are in '
          'immediate danger:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const Text(
          '• Please do not stay alone. Move near someone you trust.\n'
          '• Tell them clearly that you need help right now.\n'
          '• Contact your local emergency services or go to the nearest '
          'hospital emergency department.\n'
          '• If possible, contact your maternity care team as well.',
        ),
        const SizedBox(height: 20),
        const Text(
          'If you are unsure what to do, reach out to a trusted person '
          'or healthcare professional now. Bloom cannot provide crisis '
          'intervention or monitor your safety.',
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => context.push(Routes.safetyCircleScreen),
            child: const Text('Open my Care Circle'),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close assessment'),
        ),
      ],
    );
  }

  Widget _buildRecommendationsStep() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'You are not alone in this.',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        const Text(
          'There is no need to figure everything out at once. '
          'Here are two ways to find support.',
        ),
        const SizedBox(height: 24),
        Card(
          child: ListTile(
            leading: const Icon(Icons.people_alt_outlined),
            title: const Text('Stories from women'),
            subtitle: const Text(
              'Explore experiences shared by women on similar journeys.',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: _openSharedExperiences,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.spa_outlined),
            title: const Text('Calm Space'),
            subtitle: const Text(
              'Explore gentle practices to help you pause and reset.',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: _openCalmSpace,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'These resources are optional. If your feelings are persistent, '
          'distressing, or affecting daily life, consider speaking with '
          'your midwife, doctor, or a qualified mental health professional.',
        ),
        const SizedBox(height: 24),
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Finish'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pregnancy support'),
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
          0 => _buildSafetyStep(),
          1 => _buildConcernsStep(),
          2 => _buildUrgentSupportStep(),
          _ => _buildRecommendationsStep(),
        },
      ),
    );
  }
}
