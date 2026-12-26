import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../config/theme.dart';

class GeometricMotif extends StatelessWidget {
  const GeometricMotif({super.key, this.color, this.size = 120});

  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final palette = NaseehaTheme.palette(context);
    final baseColor = color ?? Theme.of(context).colorScheme.primary;
    final primaryStroke = baseColor.withValues(alpha: isDark ? 0.16 : 0.11);
    final accentStroke = (color ?? palette.gold).withValues(
      alpha: isDark ? 0.18 : 0.13,
    );

    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.square(size),
          painter: _GeometricMotifPainter(
            color: primaryStroke,
            accentColor: accentStroke,
          ),
        ),
      ),
    );
  }
}

class _GeometricMotifPainter extends CustomPainter {
  const _GeometricMotifPainter({
    required this.color,
    required this.accentColor,
  });

  final Color color;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.shortestSide * 0.44;
    final primaryPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.05
      ..strokeJoin = StrokeJoin.round;

    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9
      ..strokeJoin = StrokeJoin.round;

    final dotPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    // Outer subtle compass ring.
    canvas.drawCircle(center, outerRadius, accentPaint);
    canvas.drawCircle(center, outerRadius * 0.88, primaryPaint);

    // Interlocking twin squares forming a classic 8-point star (Rub el Hizb).
    _drawPolygon(canvas, center, outerRadius * 0.82, 4, -math.pi / 4, primaryPaint);
    _drawPolygon(canvas, center, outerRadius * 0.82, 4, 0, primaryPaint);

    // Mid octagon and counter-rotated octagonal rosette.
    _drawPolygon(canvas, center, outerRadius * 0.62, 8, -math.pi / 2, accentPaint);
    _drawPolygon(
      canvas,
      center,
      outerRadius * 0.56,
      8,
      -math.pi / 2 + math.pi / 8,
      primaryPaint,
    );

    // Radial harmony rays connecting the inner star vertices.
    final rayInner = outerRadius * 0.28;
    final rayOuter = outerRadius * 0.82;
    for (var i = 0; i < 8; i++) {
      final angle = (math.pi / 4 * i) - math.pi / 2;
      final start = center + Offset(math.cos(angle) * rayInner, math.sin(angle) * rayInner);
      final end = center + Offset(math.cos(angle) * rayOuter, math.sin(angle) * rayOuter);
      canvas.drawLine(start, end, accentPaint);
    }

    // Inner sanctum ring and central geometric dot.
    canvas.drawCircle(center, outerRadius * 0.28, primaryPaint);
    _drawPolygon(canvas, center, outerRadius * 0.22, 8, -math.pi / 2, accentPaint);
    canvas.drawCircle(center, outerRadius * 0.045, dotPaint);
  }

  void _drawPolygon(
    Canvas canvas,
    Offset center,
    double radius,
    int sides,
    double rotation,
    Paint paint,
  ) {
    final path = Path();
    for (var i = 0; i < sides; i++) {
      final angle = rotation + (2 * math.pi / sides) * i;
      final vertex = center + Offset(math.cos(angle) * radius, math.sin(angle) * radius);
      if (i == 0) {
        path.moveTo(vertex.dx, vertex.dy);
      } else {
        path.lineTo(vertex.dx, vertex.dy);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _GeometricMotifPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.accentColor != accentColor;
}
