import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class MoodNoteField extends StatelessWidget {
  const MoodNoteField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Would you like to add anything about how you’re feeling? (optional)',
          style: context.text.titleSmall,
        ),
        const SizedBox(height: AppSpacing.tight),
        TextField(
          controller: controller,
          minLines: 3,
          maxLines: 5,
          maxLength: 300,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(hintText: 'Only if you want to…'),
        ),
      ],
    );
  }
}
