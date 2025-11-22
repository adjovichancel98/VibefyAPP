import 'dart:math';
import 'package:flutter/material.dart';

class AdvancedAudioVisualizer extends StatefulWidget {
  const AdvancedAudioVisualizer({Key? key}) : super(key: key);

  @override
  State<AdvancedAudioVisualizer> createState() =>
      _AdvancedAudioVisualizerState();
}

class _AdvancedAudioVisualizerState extends State<AdvancedAudioVisualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<double> _barHeights = List.generate(50, (index) => 0.3);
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
              // Effet de vague
              final wave = sin(
                (i / _barHeights.length) * pi * 2 + _controller.value * pi * 4,
              );
              _barHeights[i] =
                  0.2 + (_random.nextDouble() * 0.5 + wave * 0.3).abs();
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(
          50,
          (index) => Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.5),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                height: 80 * _barHeights[index],
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.white, Colors.white.withOpacity(0.6)],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
