import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CalmSessionControls extends StatelessWidget {
  const CalmSessionControls({
    super.key,
    required this.isFirst,
    required this.isLast,
    required this.isBusy,
    required this.onPrevious,
    required this.onNext,
  });

  final bool isFirst;
  final bool isLast;
  final bool isBusy;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        OutlinedButton(
          onPressed: isFirst || isBusy ? null : onPrevious,
          child: Text(l10n.calmPrevious),
        ),
        const SizedBox(width: AppSpacing.tight),
        Expanded(
          child: FilledButton(
            onPressed: isBusy ? null : onNext,
            child: isBusy
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(isLast ? l10n.calmFinish : l10n.calmNext),
          ),
        ),
      ],
    );
  }
}
