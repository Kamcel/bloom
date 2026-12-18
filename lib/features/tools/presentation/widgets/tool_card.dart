import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_style.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_catalog.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_status_text.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ToolCard extends StatefulWidget {
  const ToolCard({
    super.key,
    required this.tool,
    required this.status,
    required this.onTap,
  });

  final ToolEntry tool;
  final ToolCardStatus status;
  final VoidCallback onTap;

  @override
  State<ToolCard> createState() => _ToolCardState();
}

class _ToolCardState extends State<ToolCard> {
  static const _ink = AppColor.deepPlum;
  static const _radius = 28.0;
  static const _border = 2.5;
  static const _shadow = 5.0;

  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  String _localizedStatus(AppLocalizations l10n) {
    final status = widget.status;

    return switch (status.type) {
      ToolStatusType.comingSoon => l10n.toolStatusComingSoon,
      ToolStatusType.open => l10n.toolStatusOpen,
      ToolStatusType.careCircleEmpty => l10n.toolCareCircleAddPeople,
      ToolStatusType.careCircleSaved => l10n.toolCareCircleSaved(
        status.count!,
        status.total!,
      ),
      ToolStatusType.checklistEmpty => l10n.toolChecklistStart,
      ToolStatusType.checklistComplete => l10n.toolChecklistComplete,
      ToolStatusType.checklistProgress => l10n.toolChecklistProgress(
        status.count!,
        status.total!,
      ),
      ToolStatusType.dueDateEmpty => l10n.toolDueDateAddDates,
      ToolStatusType.dueDate => l10n.toolDueDateStatus(status.date!),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = widget.tool.localizedTitle(l10n);
    final description = widget.tool.localizedDescription(l10n);
    final statusText = _localizedStatus(l10n);

    final accent = widget.tool.accent.resolve(context);

    final face = Color.alphaBlend(
      accent.withValues(alpha: 0.4),
      const Color(0xFFFFFFFF),
    );

    final dip = _pressed ? _shadow - 1 : 0.0;

    return Semantics(
      button: true,
      label: '$title. $description. $statusText',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        child: Padding(
          padding: const EdgeInsets.only(bottom: _shadow),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 90),
            curve: Curves.easeOut,
            transform: Matrix4.translationValues(0, dip, 0),
            padding: EdgeInsets.all(AppSpacing.group),
            decoration: BoxDecoration(
              color: face,
              borderRadius: BorderRadius.circular(_radius),
              border: Border.all(color: _ink, width: _border),
              boxShadow: [
                BoxShadow(
                  color: _ink,
                  offset: Offset(0, _shadow - dip),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: context.text.headlineSmall?.copyWith(
                          color: _ink,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: AppSpacing.tight),
                      Text(
                        description,
                        style: context.text.bodyLarge?.copyWith(color: _ink),
                      ),
                      SizedBox(height: AppSpacing.standard),
                      Text(
                        statusText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.labelMedium?.copyWith(
                          color: _ink.withValues(alpha: 0.75),
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.standard),
                _Badge(initials: widget.tool.initials, color: accent),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.initials, required this.color});

  final String initials;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFFFFFFF),
        border: Border.all(color: AppColor.deepPlum, width: 2.5),
      ),
      child: Center(
        child: Text(
          initials,
          style: context.text.titleMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w800,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }
}
