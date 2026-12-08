import 'dart:io';

import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Fills its parent. Shows the image for photos, an icon tile for PDFs or
/// for files that can't be read any more.
class PhrAttachmentThumb extends StatelessWidget {
  const PhrAttachmentThumb({
    super.key,
    required this.attachment,
    this.cacheWidth = 400,
  });

  final PhrAttachment attachment;

  /// Decode width in pixels, keeps big photos from eating memory.
  final int cacheWidth;

  bool get _isImage => attachment.mimeType.startsWith('image/');

  @override
  Widget build(BuildContext context) {
    if (!_isImage) {
      return const PhrThumbPlaceholder(icon: PhosphorIconsRegular.filePdf);
    }

    return Image.file(
      File(attachment.localPath),
      fit: BoxFit.cover,
      cacheWidth: cacheWidth,
      errorBuilder: (context, error, stackTrace) {
        return const PhrThumbPlaceholder(
          icon: PhosphorIconsRegular.imageBroken,
        );
      },
    );
  }
}

class PhrThumbPlaceholder extends StatelessWidget {
  const PhrThumbPlaceholder({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.colors.primarySoft,
      child: Center(
        child: PhosphorIcon(
          icon,
          size: 32,
          color: context.colors.textSecondary,
        ),
      ),
    );
  }
}
