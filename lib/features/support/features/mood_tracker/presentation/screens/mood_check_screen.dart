import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_check_in_form.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_saved_view.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Owns the check-in state (selection, note, saving, saved) and picks
/// which of the two views to show. Plain AppBar, plain background.
class MoodCheckInScreen extends ConsumerStatefulWidget {
  const MoodCheckInScreen({super.key, this.initialMood, this.onExploreSupport});

  /// Pre-selects a mood, e.g. from a quick-pick on the Support page.
  final MoodKind? initialMood;

  /// Opens the pregnancy assessment. When null, the support offer is hidden.
  final VoidCallback? onExploreSupport;

  @override
  ConsumerState<MoodCheckInScreen> createState() => _MoodCheckInScreenState();
}

class _MoodCheckInScreenState extends ConsumerState<MoodCheckInScreen> {
  final _noteController = TextEditingController();

  MoodKind? _selected;
  MoodKind? _savedKind;
  bool _isSaving = false;
  bool _offerDismissed = false;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialMood;
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final kind = _selected;
    if (kind == null) return;

    setState(() => _isSaving = true);

    final saved = await saveMoodCheckIn(
      ref,
      kind: kind,
      note: _noteController.text,
    );

    if (!mounted) return;

    if (!saved) {
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your check-in could not be saved. Please try again.'),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = false;
      _savedKind = kind;
    });
  }

  void _openHistory() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const MoodHistoryScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final savedKind = _savedKind;

    return Scaffold(
      appBar: AppBar(title: const Text('Mood check-in')),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: savedKind == null
              ? MoodCheckInForm(
                  key: const ValueKey('form'),
                  selected: _selected,
                  onSelected: (kind) => setState(() => _selected = kind),
                  noteController: _noteController,
                  isSaving: _isSaving,
                  onSave: _save,
                  onOpenHistory: _openHistory,
                )
              : MoodSavedView(
                  key: const ValueKey('saved'),
                  kind: savedKind,
                  showSupportOffer: savedKind.offersSupport && !_offerDismissed,
                  onExploreSupport: widget.onExploreSupport,
                  onMaybeLater: () => setState(() => _offerDismissed = true),
                  onBackToSupport: () => Navigator.of(context).pop(),
                  onViewHistory: _openHistory,
                ),
        ),
      ),
    );
  }
}
