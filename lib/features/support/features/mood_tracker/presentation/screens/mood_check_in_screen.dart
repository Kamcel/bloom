import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_controller.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_provider.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/screens/mood_history_screen.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_check_in_form.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_entry_builder.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_saved_view.dart';
import 'package:bloom/features/support/screens/pregnancy_support_assessment_screen.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MoodCheckInScreen extends ConsumerStatefulWidget {
  const MoodCheckInScreen({super.key, this.initialMood, this.onExploreSupport});

  final MoodType? initialMood;
  final VoidCallback? onExploreSupport;

  @override
  ConsumerState<MoodCheckInScreen> createState() => _MoodCheckInScreenState();
}

class _MoodCheckInScreenState extends ConsumerState<MoodCheckInScreen> {
  final _noteController = TextEditingController();

  MoodType? _selected;
  MoodEntry? _savedEntry;
  bool _prefilled = false;
  bool _isSaving = false;
  bool _offerHandled = false;

  @override
  void initState() {
    super.initState();

    final today = ref.read(todayMoodEntryProvider);

    if (today != null) {
      _applyEntry(today);
    } else {
      _selected = widget.initialMood;
    }

    ref.listenManual<MoodEntry?>(todayMoodEntryProvider, (previous, next) {
      if (_prefilled || next == null || _savedEntry != null) return;
      setState(() => _applyEntry(next));
    });
  }

  void _applyEntry(MoodEntry entry) {
    _prefilled = true;
    _selected = entry.mood;
    _noteController.text = entry.note ?? '';
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final mood = _selected;
    if (mood == null) return;

    setState(() => _isSaving = true);

    try {
      final existing = await ref
          .read(moodRepositoryProvider)
          .getEntryByDate(moodDateKey(DateTime.now()));

      final saved = await ref
          .read(moodControllerProvider.notifier)
          .saveMood(
            buildCheckInEntry(
              existing: existing,
              mood: mood,
              note: _noteController.text,
            ),
          );

      if (!mounted) return;

      setState(() {
        _isSaving = false;
        _savedEntry = saved;
        _offerHandled = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() => _isSaving = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.moodCheckInSaveError),
        ),
      );
    }
  }

  Future<void> _respondToOffer(MoodSupportResponse response) async {
    if (response == MoodSupportResponse.explored) {
      final callback = widget.onExploreSupport;

      if (callback != null) {
        callback();
      } else {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => const PregnancySupportAssessmentScreen(),
          ),
        );
      }
    }
  }

  void _openHistory() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const MoodHistoryScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final saved = _savedEntry;
    final hasToday = ref.watch(todayMoodEntryProvider) != null;

    final saveState = ref.watch(moodControllerProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.moodCheckInAppBar,
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: saved == null
              ? MoodCheckInForm(
                  key: const ValueKey('form'),
                  selected: _selected,
                  onSelected: (mood) {
                    setState(() => _selected = mood);
                  },
                  noteController: _noteController,
                  isUpdating: hasToday,
                  isSaving: _isSaving || saveState.isLoading,
                  onSave: _save,
                  onOpenHistory: _openHistory,
                )
              : MoodSavedView(
                  key: const ValueKey('saved'),
                  mood: saved.mood,
                  showSupportOffer:
                      saved.mood.offersSupport &&
                      !_offerHandled &&
                      saved.supportResponse == MoodSupportResponse.none,
                  onExploreSupport: () =>
                      _respondToOffer(MoodSupportResponse.explored),
                  onMaybeLater: () =>
                      _respondToOffer(MoodSupportResponse.dismissed),
                  onBackToSupport: () => Navigator.of(context).pop(),
                  onViewHistory: _openHistory,
                ),
        ),
      ),
    );
  }
}
