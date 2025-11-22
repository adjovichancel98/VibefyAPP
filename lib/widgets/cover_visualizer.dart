import 'dart:math';
import 'package:flutter/material.dart';

class CoverVisualizer extends StatefulWidget {
  final bool isPlaying;

  const CoverVisualizer({Key? key, required this.isPlaying}) : super(key: key);

  @override
  State<CoverVisualizer> createState() => _CoverVisualizerState();
}

class _CoverVisualizerState extends State<CoverVisualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<double> _barHeights = List.generate(40, (index) => 0.3);
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(
          duration: const Duration(milliseconds: 100),
          vsync: this,
        )..addListener(() {
          if (widget.isPlaying && mounted) {
            setState(() {
              for (int i = 0; i < _barHeights.length; i++) {
                // Créer un effet de vague
                final wave = sin(
                  (i / _barHeights.length) * pi * 2 +
                      _controller.value * pi * 4,
                );
                _barHeights[i] =
                    0.2 + (_random.nextDouble() * 0.6 + wave.abs() * 0.2);
              }
            });
          }
        });

    if (widget.isPlaying) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(CoverVisualizer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !oldWidget.isPlaying) {
      _controller.repeat();
    } else if (!widget.isPlaying && oldWidget.isPlaying) {
      _controller.stop();
      setState(() {
        for (int i = 0; i < _barHeights.length; i++) {
          _barHeights[i] = 0.2;
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isPlaying) return const SizedBox.shrink();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(
          40,
          (index) => Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.5),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                height: 60 * _barHeights[index],
                decoration: BoxDecoration(
                  color: Colors.white,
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
