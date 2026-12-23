import 'package:bloom/core/errors/bloom_error_message.dart';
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
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class DueDateCalculatorScreen extends ConsumerWidget {
  const DueDateCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    ref.watch(dueDateCalculatorControllerProvider);
    final pregnancy = ref.watch(dueDateCalculatorPregnancyProvider);

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        title: l10n.dueDateScreenTitle,
        showBack: true,
        showSkip: false,
      ),
      body: pregnancy.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(dueDateCalculatorPregnancyProvider),
          message: BloomErrorMessage.from(error),
        ),
        data: (record) {
          if (record == null) {
            return AppEmptyView(
              title: l10n.dueDateSetupTitle,
              message: l10n.dueDateSetupMessage,
            );
          }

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

  bool _calculated = false;
  bool _changed = false;
  bool _saving = false;
  String? _error;

  DueDateCalculatorController get _controller =>
      ref.read(dueDateCalculatorControllerProvider.notifier);

  @override
  void initState() {
    super.initState();

    _draft = applyMethodDefaults(widget.saved);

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
        _error = _localizedValidationMessage(message);
        _result = null;
        _calculated = false;
      });
      return;
    }

    try {
      setState(() {
        _error = null;
        _result = _controller.calculatePreview(_draft);
        _calculated = true;
      });
    } on ArgumentError catch (error) {
      setState(() {
        _error = _localizedArgumentError('${error.message}');
        _result = null;
        _calculated = false;
      });
      return;
    }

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

      final l10n = AppLocalizations.of(context)!;
      showPhrSnack(context, l10n.dueDateSaved);
    } on ProviderConfirmedDateChangeRequiresConfirmation {
      if (!mounted) return;

      setState(() => _saving = false);

      final replace = await _confirmReplacingConfirmedDate();
      if (replace == true && mounted) {
        await _save(confirmReplace: true);
      }
    } on ArgumentError catch (error) {
      if (!mounted) return;

      setState(() {
        _saving = false;
        _error = _localizedArgumentError('${error.message}');
      });
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[DueDate] save failed: $error\n$stackTrace');
      }

      if (!mounted) return;

      setState(() => _saving = false);
      final l10n = AppLocalizations.of(context)!;
      showPhrSnack(context, l10n.dueDateSaveError);
    }
  }

  Future<bool?> _confirmReplacingConfirmedDate() {
    final l10n = AppLocalizations.of(context)!;

    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.dueDateReplaceTitle),
        content: Text(l10n.dueDateReplaceMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.dueDateKeep),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.dueDateReplace),
          ),
        ],
      ),
    );
  }

  String _localizedValidationMessage(String message) {
    final l10n = AppLocalizations.of(context)!;

    return switch (message) {
      'Please select how your pregnancy is dated.' =>
        l10n.dueDateErrorSelectMethod,
      'Please enter the first day of your last menstrual period.' =>
        l10n.dueDateErrorLmp,
      'Please tell us whether your menstrual cycles are regular.' =>
        l10n.dueDateErrorCycleRegularity,
      'Please enter a cycle length between 21 and 35 days.' =>
        l10n.dueDateErrorCycleLength,
      'Please enter your conception date.' => l10n.dueDateErrorConception,
      'Please enter your embryo transfer date.' => l10n.dueDateErrorTransfer,
      'Embryo age must be 3, 5 or 6 days.' => l10n.dueDateErrorEmbryoAge,
      'Please enter your ultrasound date.' => l10n.dueDateErrorScanDate,
      'Please enter the gestational weeks from your scan.' =>
        l10n.dueDateErrorScanWeeks,
      'Gestational days must be between 0 and 6.' => l10n.dueDateErrorScanDays,
      'Please enter your estimated due date.' => l10n.dueDateErrorEstimatedDate,
      'Please enter the due date confirmed by your healthcare professional.' =>
        l10n.dueDateErrorConfirmedDate,
      'We could not calculate your estimated due date. Please check your information.' =>
        l10n.dueDateErrorCalculation,
      'Please check your pregnancy dating information.' =>
        l10n.dueDateErrorGeneral,
      _ => message,
    };
  }

  String _localizedArgumentError(String message) {
    final l10n = AppLocalizations.of(context)!;

    return switch (message) {
      'The last period date cannot be in the future.' =>
        l10n.dueDateErrorLmpFuture,
      'That date is too long ago for a current pregnancy.' =>
        l10n.dueDateErrorLmpTooOld,
      'Gestational weeks must be between 0 and 40.' =>
        l10n.dueDateErrorWeeksRange,
      'Gestational days must be between 0 and 6.' => l10n.dueDateErrorDaysRange,
      'Gestational age cannot exceed 40 weeks.' => l10n.dueDateErrorAgeLimit,
      'The scan date cannot be in the future.' => l10n.dueDateErrorScanFuture,
      'The conception date cannot be in the future.' =>
        l10n.dueDateErrorConceptionFuture,
      'Embryo age must be 3, 5 or 6 days.' => l10n.dueDateErrorEmbryoAge,
      'The transfer date cannot be in the future.' =>
        l10n.dueDateErrorTransferFuture,
      _ => l10n.dueDateErrorGeneral,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
              text: l10n.dueDateConfirmedBanner,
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
              label: Text(l10n.dueDateCalculate),
            ),
          ),
          if (_error != null) ...[
            SizedBox(height: AppSpacing.standard),
            _Banner(
              icon: PhosphorIconsRegular.info,
              text: _localizedValidationMessage(_error!),
            ),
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
              child: _Banner(
                icon: PhosphorIconsRegular.heart,
                text: l10n.dueDateUnknownReassurance,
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
                label: Text(l10n.dueDateSave),
              ),
            ),
          ],
          SizedBox(height: AppSpacing.group),
          Text(
            l10n.dueDateDisclaimer,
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
