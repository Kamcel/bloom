
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_exercise.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PregnancyExerciseSection extends ConsumerWidget {
  const PregnancyExerciseSection({
    super.key,
    required this.weekNumber,
  });

  final int weekNumber;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exerciseState = ref.watch(pregnancyExerciseContentProvider);

    return exerciseState.when(
      loading: () => const _ExerciseLoadingState(),
      error: (_, __) => _ExerciseErrorState(
        onRetry: () => ref.invalidate(
          pregnancyExerciseContentProvider,
        ),
      ),
      data: (exercises) {
        final matches = exercises
            .where((exercise) => exercise.weekNumber == weekNumber)
            .toList();

        if (matches.isEmpty) {
          return const _ExerciseEmptyState();
        }

        return _ExerciseSuccessState(exercise: matches.first);
      },
    );
  }
}

class _ExerciseLoadingState extends StatelessWidget {
  const _ExerciseLoadingState();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SkeletonLine(width: 150),
          SizedBox(height: AppSpacing.standard),
          _SkeletonLine(width: double.infinity),
          SizedBox(height: AppSpacing.tight),
          _SkeletonLine(width: 220),
          SizedBox(height: AppSpacing.standard),
          _SkeletonLine(width: 110),
        ],
      ),
    );
  }
}

class _SkeletonLine extends StatelessWidget {
  const _SkeletonLine({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 12,
      decoration: BoxDecoration(
        color: context.colors.textSecondary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

class _ExerciseEmptyState extends StatelessWidget {
  const _ExerciseEmptyState();

  @override
  Widget build(BuildContext context) {
    return const _ExerciseMessage(
      message: 'No exercise suggestion is available for this week yet.',
    );
  }
}

class _ExerciseErrorState extends StatelessWidget {
  const _ExerciseErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _ExerciseMessage(
      message: 'We could not load this exercise suggestion.',
      action: TextButton(
        onPressed: onRetry,
        child: const Text('Try again'),
      ),
    );
  }
}

class _ExerciseMessage extends StatelessWidget {
  const _ExerciseMessage({
    required this.message,
    this.action,
  });

  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(message, style: context.text.bodyMedium),
          if (action != null) action!,
        ],
      ),
    );
  }
}

class _ExerciseSuccessState extends StatelessWidget {
  const _ExerciseSuccessState({required this.exercise});

  final PregnancyExercise exercise;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: ExpansionTile(
        leading: Icon(
          Icons.directions_walk_rounded,
          color: context.colors.primary,
        ),
        title: Text(
          exercise.name,
          style: context.text.titleSmall,
        ),
        subtitle: Text(
          exercise.duration,
          style: context.text.bodySmall,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.standard,
          0,
          AppSpacing.standard,
          AppSpacing.standard,
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              exercise.description,
              style: context.text.bodyMedium,
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Why it may help',
              style: context.text.titleSmall,
            ),
          ),
          const SizedBox(height: AppSpacing.tight),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              exercise.advantage,
              style: context.text.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
