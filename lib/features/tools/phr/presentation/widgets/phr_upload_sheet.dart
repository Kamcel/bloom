import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_l10n.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_file_service.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

Future<PhrUploadSource?> showPhrUploadSheet(BuildContext context) {
  return showModalBottomSheet<PhrUploadSource>(
    context: context,
    useSafeArea: true,
    backgroundColor: context.colors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(kPhrSheetRadius),
      ),
    ),
    builder: (_) => const _UploadSheet(),
  );
}

class _UploadSheet extends StatelessWidget {
  const _UploadSheet();

  @override
  Widget build(BuildContext context) {
    final l10n = context.phrL10n;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.standard),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.phrUploadTitle, style: context.text.titleLarge),
            SizedBox(height: AppSpacing.group),
            Row(
              children: [
                _SourceTile(
                  label: l10n.phrCamera,
                  icon: PhosphorIconsRegular.camera,
                  color: AppColor.mutedRose,
                  source: PhrUploadSource.camera,
                ),
                SizedBox(width: AppSpacing.standard),
                _SourceTile(
                  label: l10n.phrImages,
                  icon: PhosphorIconsRegular.image,
                  color: AppColor.deepLavender,
                  source: PhrUploadSource.images,
                ),
                SizedBox(width: AppSpacing.standard),
                _SourceTile(
                  label: l10n.phrPdf,
                  icon: PhosphorIconsRegular.filePdf,
                  color: context.colors.success,
                  source: PhrUploadSource.pdf,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.group),
            Center(
              child: Text(
                l10n.phrSupportedFormats,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.group),
          ],
        ),
      ),
    );
  }
}

class _SourceTile extends StatelessWidget {
  const _SourceTile({
    required this.label,
    required this.icon,
    required this.color,
    required this.source,
  });

  final String label;
  final IconData icon;
  final Color color;
  final PhrUploadSource source;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: color.withValues(alpha: 0.08),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(color: color.withValues(alpha: 0.2)),
        ),
        child: InkWell(
          onTap: () => Navigator.of(context).pop(source),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.standard),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: context.colors.card,
                    borderRadius: AppRadius.cardAll,
                  ),
                  child: Center(
                    child: PhosphorIcon(icon, color: color, size: 28),
                  ),
                ),
                SizedBox(height: AppSpacing.tight),
                Text(label, style: context.text.titleSmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
