import 'dart:math';
import 'package:flutter/material.dart';

class SquircleClipper extends CustomClipper<Path> {
  final double radius;

  const SquircleClipper({this.radius = 28});

  @override
  Path getClip(Size size) {
    final path = Path();
    final double w = size.width;
    final double h = size.height;
    
    // Using n=4 for superellipse
    const double n = 4.0;
    final double a = w / 2;
    final double b = h / 2;

    for (double i = 0; i <= 360; i += 1) {
      double angle = i * pi / 180;
      double cosA = cos(angle);
      double sinA = sin(angle);

      double x = pow(cosA.abs(), 2 / n) * a * cosA.sign;
      double y = pow(sinA.abs(), 2 / n) * b * sinA.sign;

      if (i == 0) {
        path.moveTo(a + x, b + y);
      } else {
        path.lineTo(a + x, b + y);
      }
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
