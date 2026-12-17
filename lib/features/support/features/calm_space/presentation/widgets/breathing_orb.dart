import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class BreathingOrb extends StatefulWidget {
  const BreathingOrb({super.key});

  @override
  State<BreathingOrb> createState() => _BreathingOrbState();
}

class _BreathingOrbState extends State<BreathingOrb>
    with SingleTickerProviderStateMixin {
  static const _inhaleShare = 0.4;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 10),
  );

  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.of(context).disableAnimations;

    if (_reduceMotion) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_reduceMotion) {
      return _Orb(grow: 0.5, label: l10n.calmBreathePrompt);
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        final inhaling = t < _inhaleShare;

        final grow = inhaling
            ? Curves.easeInOut.transform(t / _inhaleShare)
            : 1 -
                  Curves.easeInOut.transform(
                    (t - _inhaleShare) / (1 - _inhaleShare),
                  );

        return _Orb(
          grow: grow,
          label: inhaling ? l10n.calmBreatheIn : l10n.calmBreatheOut,
        );
      },
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.grow, required this.label});

  final double grow;
  final String label;

  @override
  Widget build(BuildContext context) {
    final size = 110 + 70 * grow;

    return SizedBox(
      height: 200,
      child: Center(
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.primarySoft.withValues(
              alpha: 0.35 + 0.3 * grow,
            ),
            boxShadow: [
              BoxShadow(
                color: context.colors.primarySoft.withValues(alpha: 0.4),
                blurRadius: 24 + 20 * grow,
              ),
            ],
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: context.text.labelLarge,
          ),
        ),
      ),
    );
  }
}
