import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class JournalHeader extends StatelessWidget {
  const JournalHeader({super.key, required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text('The Journal', style: context.text.headlineMedium),
        ),
        IconButton.filled(
          tooltip: 'New entry',
          onPressed: onAdd,
          style: IconButton.styleFrom(
            backgroundColor: context.colors.success,
            foregroundColor: context.colors.textPrimary,
            minimumSize: const Size(48, 48),
          ),
          icon: const Icon(Icons.add_rounded),
        ),
      ],
    );
  }
}
