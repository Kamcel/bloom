import 'package:flutter/material.dart';

class JournalSaveButton extends StatelessWidget {
  const JournalSaveButton({
    super.key,
    required this.isEditing,
    required this.isLoading,
    required this.onPressed,
  });

  final bool isEditing;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(isEditing ? 'Save changes' : 'Save entry'),
    );
  }
}
