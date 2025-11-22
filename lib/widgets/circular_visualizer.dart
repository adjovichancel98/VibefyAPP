import 'dart:math';
import 'package:flutter/material.dart';

class CircularVisualizer extends StatefulWidget {
  const CircularVisualizer({Key? key}) : super(key: key);

  @override
  State<CircularVisualizer> createState() => _CircularVisualizerState();
}

class _CircularVisualizerState extends State<CircularVisualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<double> _barHeights = List.generate(30, (index) => 0.3);
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(
          duration: const Duration(milliseconds: 100),
          vsync: this,
        )..addListener(() {
          setState(() {
            for (int i = 0; i < _barHeights.length; i++) {
              _barHeights[i] = 0.3 + _random.nextDouble() * 0.7;
            }
          });
        });
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: 80,
      child: CustomPaint(painter: CircularVisualizerPainter(_barHeights)),
    );
  }
}

class CircularVisualizerPainter extends CustomPainter {
  final List<double> barHeights;

  CircularVisualizerPainter(this.barHeights);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 3;

    for (int i = 0; i < barHeights.length; i++) {
      final angle = (i / barHeights.length) * 2 * pi;
      final barHeight = barHeights[i] * 20;

      final startX = center.dx + cos(angle) * radius;
      final startY = center.dy + sin(angle) * radius;
      final endX = center.dx + cos(angle) * (radius + barHeight);
      final endY = center.dy + sin(angle) * (radius + barHeight);

      final paint = Paint()
        ..color = Colors.white
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint);
    }
  }

  @override
  bool shouldRepaint(CircularVisualizerPainter oldDelegate) => true;
}
