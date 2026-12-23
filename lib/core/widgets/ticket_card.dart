import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// A ticket-shaped card: title and picture on top, a dashed tear line with
/// notches, then a short footer. Presses in gently when touched.
class TicketCard extends StatefulWidget {
  const TicketCard({
    super.key,
    required this.title,
    required this.art,
    required this.footer,
    required this.color,
    required this.onTap,
    required this.semanticLabel,
    this.trailing,
  });

  final Widget title;
  final Widget art;
  final String footer;
  final String? trailing;
  final Color color;
  final VoidCallback onTap;
  final String semanticLabel;

  @override
  State<TicketCard> createState() => _TicketCardState();
}

class _TicketCardState extends State<TicketCard> {
  static const Color _ink = Color(0xFF241A26);
  static const double _footerHeight = 52;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    // Footer height follows the text size so large text never clips.
    final footerHeight = MediaQuery.textScalerOf(context).scale(_footerHeight);
    final footerStyle = context.text.labelMedium?.copyWith(
      color: _ink,
      fontWeight: FontWeight.w600,
    );

    return Semantics(
      container: true,
      button: true,
      label: widget.semanticLabel,
      onTap: widget.onTap,
      excludeSemantics: true,
      child: AnimatedScale(
        scale: _pressed && !context.reduceMotion ? 0.97 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: ClipPath(
          clipper: _TicketClipper(footerHeight),
          child: Material(
            color: widget.color,
            child: InkWell(
              onTap: widget.onTap,
              onHighlightChanged: (value) => setState(() => _pressed = value),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.group),
                    child: Row(
                      children: [
                        Expanded(child: widget.title),
                        const SizedBox(width: AppSpacing.min),
                        widget.art,
                      ],
                    ),
                  ),
                  CustomPaint(
                    size: const Size(double.infinity, 1),
                    painter: _DashPainter(_ink.withValues(alpha: 0.35)),
                  ),
                  SizedBox(
                    height: footerHeight,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.group,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.footer,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: footerStyle,
                            ),
                          ),
                          if (widget.trailing != null) ...[
                            Text(widget.trailing!, style: footerStyle),
                            const SizedBox(width: AppSpacing.tight),
                          ],
                          const Icon(
                            Icons.arrow_outward_rounded,
                            size: AppSize.iconSmall,
                            color: _ink,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The round white badge that holds a card's picture.
class TicketArt extends StatelessWidget {
  const TicketArt({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = context.responsive.width < 340 ? 64.0 : 84.0;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: child,
    );
  }
}

class _TicketClipper extends CustomClipper<Path> {
  const _TicketClipper(this.footerHeight);

  final double footerHeight;

  @override
  Path getClip(Size size) {
    const notch = 10.0;
    final y = size.height - footerHeight;
    final card = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          const Radius.circular(AppRadius.feature),
        ),
      );
    final holes = Path()
      ..addOval(Rect.fromCircle(center: Offset(0, y), radius: notch))
      ..addOval(Rect.fromCircle(center: Offset(size.width, y), radius: notch));

    return Path.combine(PathOperation.difference, card, holes);
  }

  @override
  bool shouldReclip(_TicketClipper old) => old.footerHeight != footerHeight;
}

class _DashPainter extends CustomPainter {
  const _DashPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5;

    for (var x = 16.0; x < size.width - 16; x += 9) {
      canvas.drawLine(Offset(x, 0), Offset(x + 5, 0), paint);
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.color != color;
}
