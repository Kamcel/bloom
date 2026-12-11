import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PregnancyOverviewCard extends StatelessWidget {
  const PregnancyOverviewCard({
    super.key,
    required this.dueDate,
    required this.onTap,
  });

  final DateTime? dueDate;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (dueDate == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            'Your estimated due date is not available yet.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      );
    }

    final today = DateUtils.dateOnly(DateTime.now());
    final due = DateUtils.dateOnly(dueDate!);
    final daysRemaining = due.difference(today).inDays;
    final daysPregnant = 280 - daysRemaining;

    final weeks = (daysPregnant ~/ 7).clamp(0, 42);
    final days = daysPregnant.remainder(7).abs();

    final progress = (daysPregnant / 280).clamp(0.0, 1.0);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'YOUR PREGNANCY',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 12),
              Text(
                '$weeks weeks, $days days',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 6),
              Text(
                daysRemaining >= 0
                    ? '$daysRemaining days to your estimated due date'
                    : 'Your estimated due date has passed',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: colors.primary.withValues(alpha: 0.12),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Estimated due date',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    DateFormat('d MMM yyyy').format(due),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'View my pregnancy →',
                  style: TextStyle(
                    color: colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
