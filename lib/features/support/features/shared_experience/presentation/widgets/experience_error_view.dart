import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class ExperienceErrorView extends StatelessWidget {
  const ExperienceErrorView({
    super.key,
    required this.onRetry,
    this.message = 'We couldn’t load the shared experiences.',
  });

  final VoidCallback onRetry;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.group),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // const Icon(Icons.error_outline_rounded, size: 40),
            Image.asset(
              'assets/images/state_images/bloom_error.webp',
              fit: BoxFit.cover,
              height: 300,
              width: 150,
            ),
            const SizedBox(height: AppSpacing.standard),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.text.titleMedium,
            ),
            TextButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}
