import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:bloom/features/tools/safety_circle/presentation/controllers/safety_circle_controller.dart';
import 'package:bloom/features/tools/safety_circle/presentation/utils/care_circle_l10n.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_slot_style.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:uuid/uuid.dart';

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
      showScSnack(context, context.careL10n.careCircleSavingError);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(safetyCircleControllerProvider);

    final l10n = context.careL10n;
    final accent = _slot.accent(context);

    return PopScope(
      canPop: !_saving,
      child: Scaffold(
        backgroundColor: context.colors.background,
        appBar: CustomAppBar(
          title: _isEdit
              ? l10n.careCircleEditSlot(_slot.label(context))
              : l10n.careCircleAddSlot(_slot.label(context)),
          showBack: true,
          showSkip: false,
        ),
        body: Form(
          key: _formKey,
          child: Padding(
            padding: scScreenInsets,
            child: ListView(
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.standard,
              ),
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.standard),
                  decoration: BoxDecoration(
                    color: _slot.tint(context),
                    borderRadius: AppRadius.cardAll,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PhosphorIcon(_slot.icon, color: accent, size: 24),
                      const SizedBox(width: AppSpacing.standard),
                      Expanded(
                        child: Text(
                          _slot.whyItHelps(context),
                          style: context.text.bodyMedium?.copyWith(
                            color: context.colors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.group),
                _Label(_slot.nameLabel(context)),
                const SizedBox(height: AppSpacing.tight),
                TextFormField(
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: (value) => nullIfBlank(value) == null
                      ? l10n.careCirclePleaseAddName
                      : null,
                ),
                const SizedBox(height: AppSpacing.group),
                _Label(
                  _slot.requiresPhone
                      ? l10n.careCirclePhoneNumber
                      : l10n.careCirclePhoneOptional,
                ),
                const SizedBox(height: AppSpacing.tight),
                TextFormField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    hintText: '+234 800 000 0000',
                  ),
                  validator: (value) => validateScPhone(
                    context,
                    value,
                    required: _slot.requiresPhone,
                  ),
                ),
                if (_slot.hasAddress) ...[
                  const SizedBox(height: AppSpacing.group),
                  _Label(
                    _slot.isHospital
                        ? l10n.careCircleAddressOptional
                        : l10n.careCircleClinicAddressOptional,
                  ),
                  const SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _address,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.next,
                    minLines: 1,
                    maxLines: 3,
                  ),
                ],
                if (_slot.isHospital) ...[
                  const SizedBox(height: AppSpacing.group),
                  _Label(l10n.careCircleTownOptional),
                  const SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _town,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: AppSpacing.group),
                  _Label(l10n.careCircleLgaOptional),
                  const SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _lga,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                  ),
                  const SizedBox(height: AppSpacing.standard),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _isOpen24Hours,
                    onChanged: (value) =>
                        setState(() => _isOpen24Hours = value),
                    title: Text(l10n.careCircleOpen24Title),
                    subtitle: Text(l10n.careCircleOpen24Subtitle),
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
                const EdgeInsets.symmetric(vertical: AppSpacing.standard),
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
                    : Text(
                        _isEdit
                            ? l10n.careCircleSaveChanges
                            : l10n.careCircleSave,
                      ),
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
