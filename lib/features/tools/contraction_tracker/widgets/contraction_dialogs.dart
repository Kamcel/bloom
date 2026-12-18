import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';

import 'package:flutter/material.dart';

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
}) async {
  final l10n = context.contractionL10n;

  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.contractionCancel),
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
  title: context.contractionL10n.contractionEndSessionTitle,
  message: context.contractionL10n.contractionEndSessionMessage,
  action: context.contractionL10n.contractionEndSession,
);

Future<bool> confirmDeleteSession(BuildContext context) => _confirm(
  context,
  title: context.contractionL10n.contractionDeleteSessionTitle,
  message: context.contractionL10n.contractionDeleteSessionMessage,
  action: context.contractionL10n.contractionDelete,
);
