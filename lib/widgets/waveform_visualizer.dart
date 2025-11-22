import 'dart:math';
import 'package:flutter/material.dart';

class WaveformVisualizer extends StatefulWidget {
  const WaveformVisualizer({Key? key}) : super(key: key);

  @override
  State<WaveformVisualizer> createState() => _WaveformVisualizerState();
}

class _WaveformVisualizerState extends State<WaveformVisualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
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
        return CustomPaint(
          size: const Size(double.infinity, 80),
          painter: WaveformPainter(_controller.value),
        );
      },
    );
  }
}

class WaveformPainter extends CustomPainter {
  final double animationValue;

  WaveformPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    final waveLength = size.width / 3;
    final amplitude = size.height / 3;

    path.moveTo(0, size.height / 2);

    for (double x = 0; x <= size.width; x++) {
      final y =
          size.height / 2 +
          amplitude * sin((x / waveLength + animationValue) * 2 * pi);
      path.lineTo(x, y);
    }

    canvas.drawPath(path, paint);

    // Deuxième vague
    final path2 = Path();
    paint.color = Colors.white.withOpacity(0.5);
    path2.moveTo(0, size.height / 2);

    for (double x = 0; x <= size.width; x++) {
      final y =
          size.height / 2 +
          amplitude *
              0.7 *
              sin((x / waveLength + animationValue + 0.5) * 2 * pi);
      path2.lineTo(x, y);
    }

    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(WaveformPainter oldDelegate) => true;
}
