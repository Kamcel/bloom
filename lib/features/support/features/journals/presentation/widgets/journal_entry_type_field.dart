import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/utils/journal_entry_presentation.dart';
import 'package:flutter/material.dart';

class JournalEntryTypeField extends StatelessWidget {
  const JournalEntryTypeField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final JournalEntryType value;
  final ValueChanged<JournalEntryType> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<JournalEntryType>(
      initialValue: value,
      decoration: const InputDecoration(),
      items: [
        for (final type in JournalEntryType.values)
          DropdownMenuItem(
            value: type,
            child: Text(type.localizedLabel(context)),
          ),
      ],
      onChanged: (selected) {
        if (selected != null) onChanged(selected);
      },
    );
  }
}
