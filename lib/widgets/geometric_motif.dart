import 'dart:math' as math;

import 'package:flutter/material.dart';

class GeometricMotif extends StatelessWidget {
  const GeometricMotif({super.key, this.color, this.size = 120});

  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        size: Size.square(size),
        painter: _GeometricMotifPainter(
          color: (color ?? Theme.of(context).colorScheme.primary).withValues(
            alpha: 0.13,
          ),
        ),
      ),
    );
  }
}

class _GeometricMotifPainter extends CustomPainter {
  const _GeometricMotifPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide * 0.38;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    for (var layer = 0; layer < 3; layer++) {
      final path = Path();
      final layerRadius = radius * (1 - layer * 0.2);
      for (var point = 0; point < 8; point++) {
        final angle = (math.pi / 4 * point) - math.pi / 2;
        final vertex =
            center +
            Offset(
              math.cos(angle) * layerRadius,
              math.sin(angle) * layerRadius,
            );
        if (point == 0) {
          path.moveTo(vertex.dx, vertex.dy);
        } else {
          path.lineTo(vertex.dx, vertex.dy);
        }
      }
      path.close();
      canvas.drawPath(path, paint);

      final innerRadius = layerRadius * 0.52;
      final inner = Path();
      for (var point = 0; point < 8; point++) {
        final angle =
            (math.pi / 4 * point) +
            (layer.isEven ? 0 : math.pi / 8) -
            math.pi / 2;
        final vertex =
            center +
            Offset(
              math.cos(angle) * innerRadius,
              math.sin(angle) * innerRadius,
            );
        if (point == 0) {
          inner.moveTo(vertex.dx, vertex.dy);
        } else {
          inner.lineTo(vertex.dx, vertex.dy);
        }
      }
      inner.close();
      canvas.drawPath(inner, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GeometricMotifPainter oldDelegate) =>
      oldDelegate.color != color;
}
