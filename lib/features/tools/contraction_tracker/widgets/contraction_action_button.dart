import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';

import 'package:flutter/material.dart';

class ContractionActionButton extends StatelessWidget {
  const ContractionActionButton({
    super.key,
    required this.isContractionActive,
    required this.isBusy,
    required this.onPressed,
  });

  final bool isContractionActive;
  final bool isBusy;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;
    final label = isContractionActive
        ? l10n.contractionStopContraction
        : l10n.contractionStartContraction;

    final background = isContractionActive
        ? context.colors.primarySoft.withValues(alpha: 0.6)
        : context.colors.primary;
    final foreground = isContractionActive
        ? context.colors.textPrimary
        : context.colors.onPrimary;

    return Semantics(
      button: true,
      label: isContractionActive
          ? l10n.contractionStopContraction
          : l10n.contractionStartContraction,
      excludeSemantics: true,
      child: Material(
        color: background,
        shape: const CircleBorder(),
        elevation: 0,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: isBusy ? null : onPressed,
          child: SizedBox(
            width: 168,
            height: 168,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isBusy)
                  SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      color: foreground,
                    ),
                  )
                else
                  Icon(
                    isContractionActive
                        ? Icons.stop_rounded
                        : Icons.bolt_rounded,
                    size: 48,
                    color: foreground,
                  ),
                const SizedBox(height: 8),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: context.text.labelLarge?.copyWith(color: foreground),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
