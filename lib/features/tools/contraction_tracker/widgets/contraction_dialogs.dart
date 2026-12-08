import 'package:flutter/material.dart';

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(action),
        ),
      ],
    ),
  );

  return result == true;
}

Future<bool> confirmEndSession(BuildContext context) => _confirm(
  context,
  title: 'End this session?',
  message: 'Your contractions are saved. You can still look back at them any time.',
  action: 'End session',
);

Future<bool> confirmDeleteSession(BuildContext context) => _confirm(
  context,
  title: 'Delete this session?',
  message: 'It will be removed from this device and can’t be restored.',
  action: 'Delete',
);
