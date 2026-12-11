import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_style.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_catalog.dart';

import 'package:flutter/material.dart';

/// A tool card in the chunky "sticker" style: a pastel face, a thick dark
/// outline, a hard offset shadow, a round initials badge top right, and three
/// lines of text. It dips into its shadow when pressed.
class ToolCard extends StatefulWidget {
  const ToolCard({
    super.key,
    required this.tool,
    required this.statusText,
    required this.onTap,
  });

  final ToolEntry tool;

  /// The small bottom line, e.g. "3 of 5 saved".
  final String statusText;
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

  @override
  Widget build(BuildContext context) {
    final accent = widget.tool.accent.resolve(context);
    // A light tint of the accent over white gives the pastel face.
    final face = Color.alphaBlend(
      accent.withValues(alpha: 0.4),
      const Color(0xFFFFFFFF),
    );
    final dip = _pressed ? _shadow - 1 : 0.0;

    return Semantics(
      button: true,
      label:
          '${widget.tool.title}. ${widget.tool.tagline}. '
          '${widget.statusText}',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        child: Padding(
          // Room for the shadow so the list spacing stays even.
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
                        widget.tool.title,
                        style: context.text.headlineSmall?.copyWith(
                          color: _ink,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: AppSpacing.tight),
                      Text(
                        widget.tool.tagline,
                        style: context.text.bodyLarge?.copyWith(color: _ink),
                      ),
                      SizedBox(height: AppSpacing.standard),
                      Text(
                        widget.statusText,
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
