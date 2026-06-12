import 'package:flutter/material.dart';
import '../models/sound.dart';
import '../design/glass_card.dart';
import '../design/squircle_clipper.dart';
import 'waveform_visualiser.dart';

class SoundCard extends StatefulWidget {
  final Sound sound;
  final bool isPlaying;
  final bool isPremiumLocked;
  final VoidCallback onTap;

  const SoundCard({
    super.key,
    required this.sound,
    required this.isPlaying,
    required this.isPremiumLocked,
    required this.onTap,
  });

  @override
  State<SoundCard> createState() => _SoundCardState();
}

class _SoundCardState extends State<SoundCard> with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _scaleController.animateTo(0.97, duration: const Duration(milliseconds: 60));
  }

  void _handleTapUp(TapUpDetails details) {
    if (widget.isPlaying) {
      _scaleController.animateTo(1.0, duration: const Duration(milliseconds: 200));
    } else {
      // Spring effect
      _scaleController.animateTo(1.04, duration: const Duration(milliseconds: 150)).then((_) {
        _scaleController.animateTo(1.0, duration: const Duration(milliseconds: 200));
      });
    }
    widget.onTap();
  }

  void _handleTapCancel() {
    _scaleController.animateTo(1.0, duration: const Duration(milliseconds: 100));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: AnimatedBuilder(
        animation: _scaleController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleController.value == 0 ? 1.0 : _scaleController.value,
            child: child,
          );
        },
        child: AspectRatio(
            aspectRatio: 1,
            child: GlassCard(
              isActive: widget.isPlaying,
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      ClipPath(
                        clipper: const SquircleClipper(radius: 28),
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: widget.sound.iconGradient,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Icon(
                            widget.sound.icon,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),
                      if (widget.isPremiumLocked)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.black45,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.lock,
                              size: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.sound.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (widget.isPlaying) ...[
                    const SizedBox(height: 8),
                    WaveformVisualiser(
                      color: widget.sound.iconGradient.last,
                      isPlaying: true,
                    ),
                  ],
                ],
              ),
            ),
        ),
      ),
    );
  }
}
