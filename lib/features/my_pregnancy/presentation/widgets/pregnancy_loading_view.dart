import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/blank_box.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/stat_grid.dart';
import 'package:flutter/material.dart';

/// Mirrors [PregnancySuccessView] with plain blank boxes (no shimmer).
/// Keep the spacing here in step with the success layout.
class PregnancyLoadingView extends StatelessWidget {
  const PregnancyLoadingView({super.key, this.showGlance = true});

  /// Success hides "Pregnancy at a glance" for weeks 1-2, so set this to
  /// false if you'd rather the placeholder match that first screen exactly.
  final bool showGlance;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading your pregnancy information',
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: AppSpacing.breathing),
          children: [
            const _SelectorBlank(),
            const _OverviewBlank(),
            const _HeadingBlank(),
            const _CardBlank(height: 150),
            if (showGlance) ...[
              const _HeadingBlank(),
              StatGrid(
                children: List.generate(4, (_) => const BlankBox(height: 130)),
              ),
            ],
            const _HeadingBlank(),
            const _CardBlank(height: 130),
            const _HeadingBlank(),
            const _CardBlank(height: 110),
            const _HeadingBlank(),
            const _CardBlank(height: 64),
            const _CardBlank(height: 64),
            const _CardBlank(height: 64),
          ],
        ),
      ),
    );
  }
}

class _SelectorBlank extends StatelessWidget {
  const _SelectorBlank();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.standard),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BlankBox(width: 180, height: 20),
          const SizedBox(height: AppSpacing.standard),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            child: Row(
              children: [
                for (var i = 0; i < 8; i++) ...[
                  const BlankBox(width: 52, height: 52, radius: 26),
                  const SizedBox(width: AppSpacing.tight),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OverviewBlank extends StatelessWidget {
  const _OverviewBlank();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(AppSpacing.standard),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlankBox(width: 120, height: 28),
          SizedBox(height: AppSpacing.tight),
          BlankBox(width: 200, height: 16),
          SizedBox(height: AppSpacing.standard),
          BlankBox(
            width: double.infinity,
            height: 220,
            radius: AppRadius.feature,
          ),
        ],
      ),
    );
  }
}

class _HeadingBlank extends StatelessWidget {
  const _HeadingBlank();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.standard,
        AppSpacing.section,
        AppSpacing.standard,
        AppSpacing.tight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlankBox(width: 190, height: 22),
          SizedBox(height: AppSpacing.tight),
          BlankBox(width: 270, height: 14),
        ],
      ),
    );
  }
}

class _CardBlank extends StatelessWidget {
  const _CardBlank({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      child: BlankBox(width: double.infinity, height: height),
    );
  }
}
