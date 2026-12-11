import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';

import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:bloom/features/tools/safety_circle/presentation/controllers/safety_circle_controller.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_slot_style.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import 'package:uuid/uuid.dart';

/// Add or edit the entry for one [slot].
///
/// New: only opened for an empty slot, so `saveContact` inserts a fresh row.
/// Edit: `updateContact` with the existing id. The DAO keeps the original
/// slot and createdAt, and rewrites the other fields.
class SafetyCircleContactFormScreen extends ConsumerStatefulWidget {
  const SafetyCircleContactFormScreen({
    super.key,
    required this.slot,
    this.existing,
  });

  final SafetyCircleSlot slot;
  final SafetyCircleContact? existing;

  @override
  ConsumerState<SafetyCircleContactFormScreen> createState() =>
      _SafetyCircleContactFormScreenState();
}

class _SafetyCircleContactFormScreenState
    extends ConsumerState<SafetyCircleContactFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _address;
  late final TextEditingController _town;
  late final TextEditingController _lga;
  late bool _isOpen24Hours;

  bool _saving = false;

  SafetyCircleSlot get _slot => widget.slot;
  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _name = TextEditingController(text: existing?.name ?? '');
    _phone = TextEditingController(text: existing?.phoneNumber ?? '');
    _address = TextEditingController(text: existing?.address ?? '');
    _town = TextEditingController(text: existing?.town ?? '');
    _lga = TextEditingController(text: existing?.lga ?? '');
    _isOpen24Hours = existing?.isOpen24Hours ?? false;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    _town.dispose();
    _lga.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);

    final controller = ref.read(safetyCircleControllerProvider.notifier);
    final now = DateTime.now();
    final existing = widget.existing;

    // Fields a slot doesn't show keep whatever is already stored.
    final address = _slot.hasAddress
        ? nullIfBlank(_address.text)
        : existing?.address;
    final town = _slot.isHospital ? nullIfBlank(_town.text) : existing?.town;
    final lga = _slot.isHospital ? nullIfBlank(_lga.text) : existing?.lga;
    final open24 = _slot.isHospital
        ? _isOpen24Hours
        : (existing?.isOpen24Hours ?? false);

    try {
      if (existing == null) {
        await controller.saveContact(
          SafetyCircleContact(
            id: const Uuid().v4(),
            slot: _slot,
            name: _name.text.trim(),
            phoneNumber: nullIfBlank(_phone.text),
            address: address,
            town: town,
            lga: lga,
            isOpen24Hours: open24,
            createdAt: now,
            updatedAt: now,
          ),
        );
      } else {
        await controller.updateContact(
          existing.copyWith(
            name: _name.text.trim(),
            phoneNumber: nullIfBlank(_phone.text),
            address: address,
            town: town,
            lga: lga,
            isOpen24Hours: open24,
            updatedAt: now,
          ),
        );
      }

      if (mounted) Navigator.of(context).pop();
    } catch (error, stackTrace) {
      debugPrint('SAFETY CIRCLE SAVE ERROR: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;
      setState(() => _saving = false);
      showScSnack(context, 'Couldn’t save. Please try again.');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Keeps the auto-dispose controller alive while save is awaiting.
    ref.watch(safetyCircleControllerProvider);

    final accent = _slot.accent(context);

    return PopScope(
      canPop: !_saving,
      child: Scaffold(
        backgroundColor: context.colors.background,
        appBar: CustomAppBar(
          title: _isEdit ? 'Edit ${_slot.label}' : 'Add ${_slot.label}',
          showBack: true,
          showSkip: false,
        ),
        body: Form(
          key: _formKey,
          child: Padding(
            padding: scScreenInsets,
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.standard),
              children: [
                Container(
                  padding: EdgeInsets.all(AppSpacing.standard),
                  decoration: BoxDecoration(
                    color: _slot.tint(context),
                    borderRadius: AppRadius.cardAll,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PhosphorIcon(_slot.icon, color: accent, size: 24),
                      SizedBox(width: AppSpacing.standard),
                      Expanded(
                        child: Text(
                          _slot.whyItHelps,
                          style: context.text.bodyMedium?.copyWith(
                            color: context.colors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.group),
                _Label(_slot.nameLabel),
                SizedBox(height: AppSpacing.tight),
                TextFormField(
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (value) =>
                      nullIfBlank(value) == null ? 'Please add a name' : null,
                ),
                SizedBox(height: AppSpacing.group),
                _Label(
                  _slot.requiresPhone
                      ? 'Phone number'
                      : 'Phone number (optional)',
                ),
                SizedBox(height: AppSpacing.tight),
                TextFormField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    hintText: '+234 800 000 0000',
                  ),
                  validator: (value) =>
                      validateScPhone(value, required: _slot.requiresPhone),
                ),
                if (_slot.hasAddress) ...[
                  SizedBox(height: AppSpacing.group),
                  _Label(
                    _slot.isHospital
                        ? 'Address (optional)'
                        : 'Clinic or address (optional)',
                  ),
                  SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _address,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.next,
                    minLines: 1,
                    maxLines: 3,
                  ),
                ],
                if (_slot.isHospital) ...[
                  SizedBox(height: AppSpacing.group),
                  const _Label('Town (optional)'),
                  SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _town,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: AppSpacing.group),
                  const _Label('LGA (optional)'),
                  SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _lga,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                  ),
                  SizedBox(height: AppSpacing.standard),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _isOpen24Hours,
                    onChanged: (value) =>
                        setState(() => _isOpen24Hours = value),
                    title: const Text('Provides 24-hour services'),
                    subtitle: const Text(
                      'Only turn this on if you know it’s right. Call to '
                      'confirm before you travel.',
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding:
                scScreenInsets +
                EdgeInsets.symmetric(vertical: AppSpacing.standard),
            child: SizedBox(
              height: kScButtonHeight,
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : Text(_isEdit ? 'Save changes' : 'Save'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: context.text.labelLarge);
  }
}
