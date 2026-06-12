import 'dart:ui';
import 'package:flutter/material.dart';
import 'theme.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool isActive;
  final double borderRadius;
  final double blur;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.isActive = false,
    this.borderRadius = 20,
    this.blur = 30,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: padding,
          decoration: BoxDecoration(
            color: DriftTheme.cardColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: isActive 
                ? DriftTheme.accent.withValues(alpha: 0.45)
                : const Color(0x1FFFFFFF),
              width: 1,
            ),
            boxShadow: isActive ? [
              BoxShadow(
                color: DriftTheme.accent.withValues(alpha: 0.15),
                blurRadius: 20,
                spreadRadius: 2,
              )
            ] : [],
          ),
          child: child,
        ),
      ),
    );
  }
}
