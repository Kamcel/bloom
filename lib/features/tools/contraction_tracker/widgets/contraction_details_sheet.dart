import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_intensity.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_builder.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_intensity_selector.dart';
import 'package:flutter/material.dart';

/// Opens the details sheet: intensity, an optional note, and (when
/// [allowTimeEdit] is set) corrections to the start and end times.
///
/// [onKeepTiming] adds a "Stopped by mistake? Keep timing" option, shown right
/// after a stop. [onDelete] adds a delete option.
Future<void> showContractionDetailsSheet(
  BuildContext context, {
  required Contraction contraction,
  required String title,
  required Future<void> Function(Contraction updated) onSave,
  Future<void> Function()? onKeepTiming,
  Future<void> Function()? onDelete,
  bool allowTimeEdit = false,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (context) => _DetailsSheet(
      contraction: contraction,
      title: title,
      onSave: onSave,
      onKeepTiming: onKeepTiming,
      onDelete: onDelete,
      allowTimeEdit: allowTimeEdit,
    ),
  );
}

class _DetailsSheet extends StatefulWidget {
  const _DetailsSheet({
    required this.contraction,
    required this.title,
    required this.onSave,
    required this.onKeepTiming,
    required this.onDelete,
    required this.allowTimeEdit,
  });

  final Contraction contraction;
  final String title;
  final Future<void> Function(Contraction updated) onSave;
  final Future<void> Function()? onKeepTiming;
  final Future<void> Function()? onDelete;
  final bool allowTimeEdit;

  @override
  State<_DetailsSheet> createState() => _DetailsSheetState();
}

class _DetailsSheetState extends State<_DetailsSheet> {
  late ContractionIntensity? _intensity = widget.contraction.intensity;
  late final TextEditingController _note = TextEditingController(
    text: widget.contraction.note ?? '',
  );
  late DateTime _start = widget.contraction.startedAt;
  late DateTime? _end = widget.contraction.endedAt;

  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickTime({required bool isStart}) async {
    final current = isStart ? _start : (_end ?? _start);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
    );
    if (picked == null) return;

    final updated = DateTime(
      current.year,
      current.month,
      current.day,
      picked.hour,
      picked.minute,
    );

    setState(() {
      _error = null;
      if (isStart) {
        _start = updated;
      } else {
        _end = updated;
      }
    });
  }

  /// Runs an action, then closes the sheet. A failure stays on the sheet.
  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      await action();
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = contractionErrorMessage(error);
      });
    }
  }

  void _save() {
    final end = _end;
    if (end != null && end.isBefore(_start)) {
      setState(() => _error = 'The end time can’t be before the start time.');
      return;
    }

    final note = _note.text.trim();

    _run(
      () => widget.onSave(
        widget.contraction.copyWith(
          startedAt: _start,
          endedAt: end,
          intensity: _intensity,
          note: note.isEmpty ? null : note,
          updatedAt: DateTime.now(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final duration = _end?.difference(_start);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppInsets.screenHorizontal,
          0,
          AppInsets.screenHorizontal,
          AppSpacing.group,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title, style: context.text.titleLarge),
            if (duration != null) ...[
              const SizedBox(height: 2),
              Text(
                'Lasted ${formatClock(duration)}',
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
            if (widget.allowTimeEdit) ...[
              const SizedBox(height: AppSpacing.standard),
              _TimeRow(
                label: 'Started',
                value: formatTimeOfDay(_start),
                onTap: _busy ? null : () => _pickTime(isStart: true),
              ),
              if (_end != null)
                _TimeRow(
                  label: 'Ended',
                  value: formatTimeOfDay(_end!),
                  onTap: _busy ? null : () => _pickTime(isStart: false),
                ),
            ],
            const SizedBox(height: AppSpacing.standard),
            Text(
              'How strong was it? (optional)',
              style: context.text.titleSmall,
            ),
            const SizedBox(height: AppSpacing.tight),
            ContractionIntensitySelector(
              selected: _intensity,
              onChanged: (value) => setState(() => _intensity = value),
            ),
            const SizedBox(height: AppSpacing.standard),
            TextField(
              controller: _note,
              minLines: 2,
              maxLines: 4,
              maxLength: 200,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                hintText: 'Add a note (optional)',
              ),
            ),
            if (_error != null) ...[
              Text(
                _error!,
                style: context.text.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
              const SizedBox(height: AppSpacing.tight),
            ],
            FilledButton(
              onPressed: _busy ? null : _save,
              child: _busy
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save'),
            ),
            if (widget.onKeepTiming != null)
              TextButton.icon(
                onPressed: _busy ? null : () => _run(widget.onKeepTiming!),
                icon: const Icon(Icons.undo_rounded),
                label: const Text('Stopped by mistake? Keep timing'),
              ),
            if (widget.onDelete != null)
              TextButton.icon(
                onPressed: _busy ? null : () => _run(widget.onDelete!),
                icon: const Icon(Icons.delete_outline_rounded),
                label: const Text('Delete this contraction'),
              ),
          ],
        ),
      ),
    );
  }
}

class _TimeRow extends StatelessWidget {
  const _TimeRow({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: context.text.titleSmall),
      trailing: TextButton(onPressed: onTap, child: Text(value)),
      onTap: onTap,
    );
  }
}
