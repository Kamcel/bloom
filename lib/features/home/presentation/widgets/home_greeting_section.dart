import 'package:flutter/material.dart';

class HomeGreetingSection extends StatelessWidget {
  const HomeGreetingSection({super.key, this.firstName});

  final String? firstName;

  String get _greeting {
    final hour = DateTime.now().hour;

    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final name = firstName?.trim();
    final greeting = name == null || name.isEmpty ? 'Hello' : 'Hello, $name';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$_greeting,', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 4),
        Text(
          name == null || name.isEmpty ? 'Welcome to Bloom' : greeting,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'A little more supported, every step of the way.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
