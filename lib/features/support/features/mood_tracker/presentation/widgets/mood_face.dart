import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';

import 'package:flutter/material.dart';

/// A simple drawn face (eyes and mouth only). Put it on a coloured circle.
class MoodFace extends StatelessWidget {
  const MoodFace({super.key, required this.kind, this.size = 40});

  final MoodKind kind;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _FacePainter(kind, context.colors.textPrimary),
        ),
      ),
    );
  }
}

class _FacePainter extends CustomPainter {
  _FacePainter(this.kind, this.color);

  final MoodKind kind;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    Offset p(double x, double y) => Offset(w * x, h * y);

    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.06
      ..strokeCap = StrokeCap.round;
    final fill = Paint()..color = color;
    final soft = Paint()..color = color.withValues(alpha: 0.45);

    void dotEyes() {
      canvas.drawCircle(p(.34, .42), w * .05, fill);
      canvas.drawCircle(p(.66, .42), w * .05, fill);
    }

    // Closed eye: up = happy arch, down = relaxed lid.
    void closedEye(Offset c, {required bool up}) {
      final r = w * .07;
      final path = Path()
        ..moveTo(c.dx - r, c.dy)
        ..quadraticBezierTo(
          c.dx,
          c.dy + (up ? -r * 1.6 : r * 1.6),
          c.dx + r,
          c.dy,
        );
      canvas.drawPath(path, line);
    }

    // controlY below the line = smile, above = frown.
    void mouth(double controlY, {double y = .64, double half = .18}) {
      final path = Path()
        ..moveTo(w * (.5 - half), h * y)
        ..quadraticBezierTo(w * .5, h * controlY, w * (.5 + half), h * y);
      canvas.drawPath(path, line);
    }

    switch (kind) {
      case MoodKind.good:
        closedEye(p(.34, .42), up: true);
        closedEye(p(.66, .42), up: true);
        mouth(.84, y: .62, half: .2);
      case MoodKind.calm:
        closedEye(p(.34, .42), up: false);
        closedEye(p(.66, .42), up: false);
        mouth(.72, y: .62, half: .12);
      case MoodKind.okay:
        dotEyes();
        canvas.drawLine(p(.38, .66), p(.62, .66), line);
      case MoodKind.worried:
        dotEyes();
        canvas.drawLine(p(.26, .30), p(.40, .34), line);
        canvas.drawLine(p(.74, .30), p(.60, .34), line);
        mouth(.58, y: .68, half: .12);
      case MoodKind.anxious:
        dotEyes();
        final wave = Path()
          ..moveTo(w * .34, h * .68)
          ..quadraticBezierTo(w * .42, h * .60, w * .5, h * .68)
          ..quadraticBezierTo(w * .58, h * .76, w * .66, h * .68);
        canvas.drawPath(wave, line);
        canvas.drawCircle(p(.82, .30), w * .045, soft);
      case MoodKind.sad:
        dotEyes();
        mouth(.52, y: .72, half: .18);
        canvas.drawCircle(p(.36, .55), w * .04, soft);
    }
  }

  @override
  bool shouldRepaint(_FacePainter old) =>
      old.kind != kind || old.color != color;
}
