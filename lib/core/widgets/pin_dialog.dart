import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Asks for the current PIN. Returns the six digits, or null if cancelled.
Future<String?> showVerifyPinDialog(
  BuildContext context, {
  required String title,
  required String description,
}) {
  return showDialog<String>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _VerifyPinDialog(title: title, description: description),
  );
}

/// Asks for a new PIN twice. Returns the six digits, or null if cancelled.
Future<String?> showCreatePinDialog(
  BuildContext context, {
  required String title,
  required String description,
}) {
  return showDialog<String>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _CreatePinDialog(title: title, description: description),
  );
}

final _sixDigits = RegExp(r'^\d{6}$');

List<TextInputFormatter> get _pinFormatters => [
  FilteringTextInputFormatter.digitsOnly,
  LengthLimitingTextInputFormatter(6),
];

// Each dialog is its own StatefulWidget so the text controllers live exactly
// as long as the text fields do. Disposing them in `dispose()` is the only
// safe moment: the dialog's exit animation keeps the fields on screen for a
// moment after `showDialog` returns, so disposing there breaks the widget tree.

class _VerifyPinDialog extends StatefulWidget {
  const _VerifyPinDialog({required this.title, required this.description});

  final String title;
  final String description;

  @override
  State<_VerifyPinDialog> createState() => _VerifyPinDialogState();
}

class _VerifyPinDialogState extends State<_VerifyPinDialog> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_sixDigits.hasMatch(_controller.text)) {
      setState(() => _error = 'Enter all six digits.');
      return;
    }
    Navigator.of(context).pop(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.description),
          const SizedBox(height: 18),
          TextField(
            controller: _controller,
            autofocus: true,
            obscureText: true,
            keyboardType: TextInputType.number,
            inputFormatters: _pinFormatters,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: 'Current six-digit PIN',
              counterText: '',
              errorText: _error,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Continue')),
      ],
    );
  }
}

class _CreatePinDialog extends StatefulWidget {
  const _CreatePinDialog({required this.title, required this.description});

  final String title;
  final String description;

  @override
  State<_CreatePinDialog> createState() => _CreatePinDialogState();
}

class _CreatePinDialogState extends State<_CreatePinDialog> {
  final _pin = TextEditingController();
  final _confirm = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _pin.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_sixDigits.hasMatch(_pin.text)) {
      setState(() => _error = 'Your PIN must contain six digits.');
      return;
    }
    if (_pin.text != _confirm.text) {
      setState(() => _error = 'The PINs do not match.');
      return;
    }
    Navigator.of(context).pop(_pin.text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.description),
          const SizedBox(height: 18),
          TextField(
            controller: _pin,
            autofocus: true,
            obscureText: true,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            inputFormatters: _pinFormatters,
            decoration: const InputDecoration(
              labelText: 'New six-digit PIN',
              counterText: '',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _confirm,
            obscureText: true,
            keyboardType: TextInputType.number,
            inputFormatters: _pinFormatters,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: 'Confirm PIN',
              counterText: '',
              errorText: _error,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Save PIN')),
      ],
    );
  }
}
