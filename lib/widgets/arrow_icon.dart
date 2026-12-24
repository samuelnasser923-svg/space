import 'package:flutter/material.dart';

/// The thin, round-capped arrow used by the buttons of the design.
///
/// It is drawn instead of using a font icon so the stroke weight, the shaft
/// length and the arrow head match the Figma vectors exactly.
class ArrowIcon extends StatelessWidget {
  const ArrowIcon({
    super.key,
    this.pointingLeft = false,
    this.length = 16,
    this.color = Colors.white,
  });

  /// Width of the arrow in logical pixels.
  final double length;

  final bool pointingLeft;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(length, 16),
      painter: _ArrowPainter(pointingLeft: pointingLeft, color: color),
    );
  }
}

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter({required this.pointingLeft, required this.color});

  final bool pointingLeft;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double cy = size.height / 2;

    // Keep the 2px stroke inside the vector bounds: the shaft goes from
    // x = 1 to x = w - 1 and the head wings are 7 x 6 from the tip.
    const double inset = 1.0;
    final double startX = inset;
    final double tipX = w - inset;
    const double headBack = 7.0;
    const double headHeight = 6.0;

    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.save();
    if (pointingLeft) {
      // Mirror around the horizontal center so both arrows share geometry.
      canvas.translate(w, 0);
      canvas.scale(-1, 1);
    }

    // Shaft.
    canvas.drawLine(Offset(startX, cy), Offset(tipX, cy), paint);

    // Arrow head.
    final Path head = Path()
      ..moveTo(tipX - headBack, cy - headHeight)
      ..lineTo(tipX, cy)
      ..lineTo(tipX - headBack, cy + headHeight);
    canvas.drawPath(head, paint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_ArrowPainter oldDelegate) {
    return oldDelegate.pointingLeft != pointingLeft ||
        oldDelegate.color != color;
  }
}
