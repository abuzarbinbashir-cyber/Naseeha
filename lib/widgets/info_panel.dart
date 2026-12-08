import 'package:flutter/material.dart';

import 'geometric_motif.dart';

class InfoPanel extends StatelessWidget {
  const InfoPanel({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.child,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Stack(
          children: [
            const PositionedDirectional(
              end: -34,
              top: -34,
              child: GeometricMotif(size: 132),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 30, color: colors.primary),
                const SizedBox(height: 16),
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(height: 1.55),
                ),
                if (child != null) ...[const SizedBox(height: 16), child!],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
