import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/models/dating_result.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/tools/due_date_calculator/domain/services/due_date_calculator_service.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/controllers/due_date_calculator_controller.dart';

import 'package:bloom/features/tools/due_date_calculator/presentation/providers/due_date_calculator_provider.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/widgets/due_date_input_fields.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/widgets/due_date_result_card.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Due Date Calculator.
///
/// Data flow: `dueDateCalculatorPregnancyProvider` supplies the saved
/// PregnancyRecord -> the screen edits a local draft copy -> Calculate runs
/// `calculatePreview` (nothing is written) -> Save runs `saveDating`, the only
/// call that writes.
class DueDateCalculatorScreen extends ConsumerWidget {
  const DueDateCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps the auto-dispose controller alive while saveDating is awaiting.
    ref.watch(dueDateCalculatorControllerProvider);
    final pregnancy = ref.watch(dueDateCalculatorPregnancyProvider);

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const CustomAppBar(
        title: 'Due Date Calculator',
        showBack: true,
        showSkip: false,
      ),
      body: pregnancy.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(dueDateCalculatorPregnancyProvider),
          message: '$error',
        ),
        data: (record) {
          if (record == null) {
            return const AppEmptyView(
              title: 'Let’s set up your pregnancy first',
              message:
                  'Finish the short setup questions and your due date '
                  'calculator will be ready.',
            );
          }
          // The body copies `record` once into its draft. Later saved
          // updates don't overwrite what she is typing.
          return _CalculatorBody(saved: record);
        },
      ),
    );
  }
}

class _CalculatorBody extends ConsumerStatefulWidget {
  const _CalculatorBody({required this.saved});

  final PregnancyRecord saved;

  @override
  ConsumerState<_CalculatorBody> createState() => _CalculatorBodyState();
}

class _CalculatorBodyState extends ConsumerState<_CalculatorBody> {
  final _resultKey = GlobalKey();

  late PregnancyRecord _draft;
  DatingResult? _result;

  /// True once Calculate has run for the current answers.
  bool _calculated = false;

  /// True once she has edited anything since the last save.
  bool _changed = false;

  bool _saving = false;
  String? _error;

  DueDateCalculatorController get _controller =>
      ref.read(dueDateCalculatorControllerProvider.notifier);

  @override
  void initState() {
    super.initState();
    // Same defaults the onboarding page shows, so the form and the maths
    // always agree.
    _draft = applyMethodDefaults(widget.saved);

    // Show the saved due date straight away, without a tap. If the saved
    // answers can't be calculated (for example an onboarding cycle length
    // outside 21-35), say why instead of showing nothing.
    final message = DueDateCalculatorService.validate(_draft);
    if (message == null) {
      _result = _controller.calculatePreview(_draft);
      _calculated = true;
    } else {
      _error = message;
    }
  }

  void _onChanged(PregnancyRecord next) {
    setState(() {
      _draft = next;
      _changed = true;
      _calculated = false;
      _result = null;
      _error = null;
    });
  }

  void _calculate() {
    FocusScope.of(context).unfocus();

    final message = DueDateCalculatorService.validate(_draft);
    if (message != null) {
      setState(() {
        _error = message;
        _result = null;
        _calculated = false;
      });
      return;
    }

    setState(() {
      _error = null;
      _result = _controller.calculatePreview(_draft);
      _calculated = true;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = _resultKey.currentContext;
      if (target != null) {
        Scrollable.ensureVisible(
          target,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _save({bool confirmReplace = false}) async {
    setState(() => _saving = true);

    try {
      await _controller.saveDating(
        _draft,
        confirmReplacingProviderConfirmedDate: confirmReplace,
      );

      if (!mounted) return;
      setState(() {
        _saving = false;
        _changed = false;
      });
      showPhrSnack(context, 'Saved. Your due date is up to date in Bloom.');
    } on ProviderConfirmedDateChangeRequiresConfirmation {
      if (!mounted) return;
      setState(() => _saving = false);

      final replace = await _confirmReplacingConfirmedDate();
      if (replace == true && mounted) await _save(confirmReplace: true);
    } on ArgumentError catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = '${error.message}';
      });
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[DueDate] save failed: $error\n$stackTrace');
      }
      if (!mounted) return;
      setState(() => _saving = false);
      showPhrSnack(context, 'Couldn’t save just now. Please try again.');
    }
  }

  Future<bool?> _confirmReplacingConfirmedDate() {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Replace your confirmed due date?'),
        content: const Text(
          'Your current due date was confirmed by your healthcare '
          'professional. Changing it here won’t change what they have on '
          'record. Do you want to replace it?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep it'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Replace it'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final method = _draft.datingMethod;
    final isConfirmedOnFile =
        widget.saved.datingMethod == DatingMethod.providerConfirmed;
    final result = _result;
    final showUnknown =
        _calculated && result == null && method == DatingMethod.unknown;

    return SafeArea(
      child: ListView(
        padding:
            phrScreenInsets +
            EdgeInsets.symmetric(vertical: AppSpacing.standard),
        children: [
          if (isConfirmedOnFile) ...[
            _Banner(
              icon: PhosphorIconsRegular.stethoscope,
              text:
                  'Your due date was confirmed by your healthcare '
                  'professional. If you change it here, we’ll ask you to '
                  'confirm first.',
            ),
            SizedBox(height: AppSpacing.standard),
          ],
          Container(
            padding: EdgeInsets.all(AppSpacing.standard),
            decoration: BoxDecoration(
              color: context.colors.card,
              borderRadius: BorderRadius.circular(AppRadius.feature),
              border: Border.all(
                color: context.colors.textSecondary.withValues(alpha: 0.12),
              ),
            ),
            child: DueDateInputFields(draft: _draft, onChanged: _onChanged),
          ),
          SizedBox(height: AppSpacing.standard),
          SizedBox(
            height: kPhrButtonHeight,
            child: FilledButton.icon(
              onPressed: _calculate,
              icon: const PhosphorIcon(PhosphorIconsFill.heart, size: 22),
              label: const Text('Calculate due date'),
            ),
          ),
          if (_error != null) ...[
            SizedBox(height: AppSpacing.standard),
            _Banner(icon: PhosphorIconsRegular.info, text: _error!),
          ],
          if (result != null) ...[
            SizedBox(height: AppSpacing.group),
            KeyedSubtree(
              key: _resultKey,
              child: DueDateResultCard(result: result),
            ),
          ],
          if (showUnknown) ...[
            SizedBox(height: AppSpacing.group),
            KeyedSubtree(
              key: _resultKey,
              child: const _Banner(
                icon: PhosphorIconsRegular.heart,
                text:
                    'That’s completely okay. You can add your dates whenever '
                    'you’re ready. A healthcare professional can also help you '
                    'work out how far along you are.',
              ),
            ),
          ],
          if (_changed && _calculated) ...[
            SizedBox(height: AppSpacing.standard),
            SizedBox(
              height: kPhrButtonHeight,
              child: OutlinedButton.icon(
                onPressed: _saving ? null : _save,
                icon: _saving
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : const PhosphorIcon(PhosphorIconsRegular.floppyDisk),
                label: const Text('Save to my pregnancy'),
              ),
            ),
          ],
          SizedBox(height: AppSpacing.group),
          Text(
            'This is an estimate, not a promise. Babies can arrive before or '
            'after their due date, and that’s very common. Only your '
            'healthcare professional can confirm your due date, and Bloom '
            'can’t replace their care.',
            textAlign: TextAlign.center,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.primarySoft,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(icon, color: context.colors.primary, size: 22),
          SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Text(
              text,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
