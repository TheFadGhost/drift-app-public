import 'dart:math';
import 'package:flutter/material.dart';

class WaveformVisualiser extends StatefulWidget {
  final Color color;
  final bool isPlaying;

  const WaveformVisualiser({
    super.key,
    this.color = Colors.white,
    this.isPlaying = false,
  });

  @override
  State<WaveformVisualiser> createState() => _WaveformVisualiserState();
}

class _WaveformVisualiserState extends State<WaveformVisualiser>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 833), // ~1.2 Hz
    );
    if (widget.isPlaying) _controller.repeat();
  }

  @override
  void didUpdateWidget(WaveformVisualiser oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.isPlaying && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) {
            double phase = index * (2 * pi / 5);
            double value = (sin(_controller.value * 2 * pi + phase) + 1) / 2;
            double height = 4 + (value * 12);
            
            return Container(
              width: 3,
              height: height,
              margin: const EdgeInsets.symmetric(horizontal: 1),
              decoration: BoxDecoration(
                color: widget.color.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(99),
              ),
            );
          }),
        );
      },
    );
  }
}
