import 'package:flutter/material.dart';

class Sound {
  final String id;
  final String name;
  final String assetPath;
  final List<Color> iconGradient;
  final bool isPremium;
  final IconData icon;

  const Sound({
    required this.id,
    required this.name,
    required this.assetPath,
    required this.iconGradient,
    this.isPremium = false,
    required this.icon,
  });
}
