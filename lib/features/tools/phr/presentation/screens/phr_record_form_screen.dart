import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:bloom/features/tools/phr/presentation/controllers/phr_controller.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_file_service.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_l10n.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_attachment_thumb.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_upload_flow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class PhrRecordFormScreen extends ConsumerStatefulWidget {
  const PhrRecordFormScreen._({
    super.key,
    required this.group,
    required this.recordId,
    required this.initialAttachments,
    this.existing,
  });

  factory PhrRecordFormScreen.create({
    Key? key,
    required PhrRecordGroup group,
    required String recordId,
    required List<PhrAttachment> attachments,
  }) {
    return PhrRecordFormScreen._(
      key: key,
      group: group,
      recordId: recordId,
      initialAttachments: attachments,
    );
  }

  factory PhrRecordFormScreen.edit({Key? key, required PhrRecord record}) {
    return PhrRecordFormScreen._(
      key: key,
      group: PhrRecordGroup.forCategory(record.category),
      recordId: record.id,
      initialAttachments: record.attachments,
      existing: record,
    );
  }

  final PhrRecordGroup group;
  final String recordId;
  final List<PhrAttachment> initialAttachments;
  final PhrRecord? existing;

  bool get isEdit => existing != null;

  @override
  ConsumerState<PhrRecordFormScreen> createState() =>
      _PhrRecordFormScreenState();
}

class _PhrRecordFormScreenState extends ConsumerState<PhrRecordFormScreen> {
  static const _fileService = PhrFileService();

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _title;
  late final TextEditingController _details;
  late PhrRecordCategory _category;
  late DateTime _date;
  late List<PhrAttachment> _attachments;
  late final Set<String> _persistedIds;

  bool _saving = false;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    final now = DateTime.now();

    _category = existing?.category ?? widget.group.defaultCategory;
    _title = TextEditingController(
      text: existing?.title ?? _category.localizedDefaultTitle(context),
    );
    _details = TextEditingController(text: existing?.description ?? '');
    _date = existing?.recordDate ?? DateTime(now.year, now.month, now.day);
    _attachments = [...widget.initialAttachments];
    _persistedIds = {
      for (final attachment in existing?.attachments ?? const <PhrAttachment>[])
        attachment.id,
    };
  }

  @override
  void dispose() {
    if (!_saved) {
      _fileService.deleteFiles(
        _attachments.where((a) => !_persistedIds.contains(a.id)),
      );
    }
    _title.dispose();
    _details.dispose();
    super.dispose();
  }

  Future<void> _addFiles() async {
    final result = await pickPhrAttachments(context, recordId: widget.recordId);
    if (result == null || result.attachments.isEmpty) return;

    if (!mounted) {
      await _fileService.deleteFiles(result.attachments);
      return;
    }
    setState(() => _attachments = [..._attachments, ...result.attachments]);
  }

  void _removeAttachment(PhrAttachment attachment) {
    setState(() {
      _attachments = _attachments.where((a) => a.id != attachment.id).toList();
    });

    if (!_persistedIds.contains(attachment.id)) {
      _fileService.deleteFiles([attachment]);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date.isAfter(DateTime.now()) ? DateTime.now() : _date,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _onCategoryChanged(PhrRecordCategory next) {
    setState(() {
      if (_title.text.trim() == _category.localizedDefaultTitle(context)) {
        _title.text = next.localizedDefaultTitle(context);
      }
      _category = next;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = context.phrL10n;

    if (_attachments.isEmpty) {
      showPhrSnack(context, l10n.phrAddAtLeastOneFile);
      return;
    }

    setState(() => _saving = true);

    final controller = ref.read(phrControllerProvider.notifier);
    final now = DateTime.now();
    final title = _title.text.trim();
    final details = _details.text.trim();
    final description = details.isEmpty ? null : details;
    final existing = widget.existing;

    try {
      if (existing == null) {
        await controller.createRecord(
          PhrRecord(
            id: widget.recordId,
            title: title,
            category: _category,
            recordDate: _date,
            description: description,
            attachments: _attachments,
            createdAt: now,
            updatedAt: now,
          ),
        );
      } else {
        final currentIds = _attachments.map((a) => a.id).toSet();
        final added = _attachments
            .where((a) => !_persistedIds.contains(a.id))
            .toList();
        final removed = existing.attachments
            .where((a) => !currentIds.contains(a.id))
            .toList();

        for (final attachment in added) {
          await controller.addAttachment(attachment);
        }
        for (final attachment in removed) {
          await controller.deleteAttachment(
            attachmentId: attachment.id,
            recordId: existing.id,
          );
        }

        await controller.updateRecord(
          existing.copyWith(
            title: title,
            category: _category,
            recordDate: _date,
            description: description,
            updatedAt: now,
          ),
        );

        await _fileService.deleteFiles(removed);
      }

      _saved = true;
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      showPhrSnack(context, l10n.phrSaveError);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(phrControllerProvider);

    final accent = widget.group.accent(context);
    final hasTypes = widget.group.categories.length > 1;
    final l10n = context.phrL10n;

    return PopScope(
      canPop: !_saving,
      child: Scaffold(
        backgroundColor: context.colors.background,
        appBar: CustomAppBar(
          title: widget.isEdit
              ? l10n.phrEditRecordTitle
              : l10n.phrNewRecordTitle,
          showBack: true,
          showSkip: false,
        ),
        body: Form(
          key: _formKey,
          child: Padding(
            padding: phrScreenInsets,
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.standard),
              children: [
                _Label(l10n.phrFilesLabel(_attachments.length)),
                SizedBox(height: AppSpacing.tight),
                SizedBox(
                  height: 96,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _attachments.length + 1,
                    separatorBuilder: (context, index) =>
                        SizedBox(width: AppSpacing.tight),
                    itemBuilder: (context, index) {
                      if (index == _attachments.length) {
                        return _AddFileTile(accent: accent, onTap: _addFiles);
                      }
                      final attachment = _attachments[index];
                      return _FileTile(
                        attachment: attachment,
                        onRemove: () => _removeAttachment(attachment),
                      );
                    },
                  ),
                ),
                SizedBox(height: AppSpacing.group),
                _Label(l10n.phrTitleLabel),
                SizedBox(height: AppSpacing.tight),
                TextFormField(
                  controller: _title,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(hintText: l10n.phrTitleHint),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? l10n.phrTitleRequired
                      : null,
                ),
                if (hasTypes) ...[
                  SizedBox(height: AppSpacing.group),
                  _Label(l10n.phrTypeLabel),
                  SizedBox(height: AppSpacing.tight),
                  Wrap(
                    spacing: AppSpacing.tight,
                    runSpacing: AppSpacing.tight,
                    children: [
                      for (final category in widget.group.categories)
                        ChoiceChip(
                          label: Text(category.localizedLabel(context)),
                          selected: category == _category,
                          selectedColor: accent.withValues(alpha: 0.15),
                          onSelected: (_) => _onCategoryChanged(category),
                        ),
                    ],
                  ),
                ],
                SizedBox(height: AppSpacing.group),
                _Label(l10n.phrDateLabel),
                SizedBox(height: AppSpacing.tight),
                InkWell(
                  onTap: _pickDate,
                  borderRadius: BorderRadius.circular(kPhrControlRadius),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      prefixIcon: PhosphorIcon(
                        PhosphorIconsRegular.calendarBlank,
                        color: context.colors.icon,
                      ),
                    ),
                    child: Text(
                      formatPhrDate(_date),
                      style: context.text.bodyLarge,
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.group),
                _Label(l10n.phrDetailsOptional),
                SizedBox(height: AppSpacing.tight),
                TextFormField(
                  controller: _details,
                  minLines: 3,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(hintText: l10n.phrDetailsHint),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: phrScreenInsets.add(
              EdgeInsets.symmetric(vertical: AppSpacing.standard),
            ),
            child: SizedBox(
              height: kPhrButtonHeight,
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : Text(
                        widget.isEdit
                            ? l10n.phrSaveChanges
                            : l10n.phrSaveRecord,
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

class _FileTile extends StatelessWidget {
  const _FileTile({required this.attachment, required this.onRemove});

  final PhrAttachment attachment;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 96,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: AppRadius.cardAll,
            child: PhrAttachmentThumb(attachment: attachment, cacheWidth: 300),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: Semantics(
              button: true,
              label: context.phrL10n.phrRemoveFile,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: context.colors.textPrimary.withValues(alpha: 0.8),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: PhosphorIcon(
                      PhosphorIconsBold.x,
                      size: 12,
                      color: context.colors.card,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddFileTile extends StatelessWidget {
  const _AddFileTile({required this.accent, required this.onTap});

  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.phrL10n.phrAddAnotherFile,
      child: Material(
        color: accent.withValues(alpha: 0.08),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(color: accent.withValues(alpha: 0.3)),
        ),
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: 96,
            child: Center(
              child: PhosphorIcon(PhosphorIconsBold.plus, color: accent),
            ),
          ),
        ),
      ),
    );
  }
}
