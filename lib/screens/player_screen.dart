import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import '../models/track.dart';

class PlayerScreen extends StatefulWidget {
  final Track track;
  final List<Track> playlist;

  const PlayerScreen({Key? key, required this.track, required this.playlist})
    : super(key: key);

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen>
    with SingleTickerProviderStateMixin {
  PageController? _pageController;
  int _currentIndex = 0;
  bool _isPlaying = false;
  bool _isLiked = false;
  bool _isShuffle = false;
  bool _isRepeat = false;
  double _currentPosition = 0;
  double _volume = 70;
  Timer? _timer;

  // Couleurs dynamiques
  Color _dominantColor = const Color(0xFF4A4A4A);
  Color _vibrantColor = const Color(0xFF1DB954);
  bool _isLoadingColors = true;

  late AnimationController _colorAnimationController;
  Animation<Color?>? _colorAnimation;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.playlist.indexOf(widget.track);
    _isLiked = widget.track.isLiked;

    // Animation controller pour les transitions de couleur
    _colorAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _pageController = PageController(
            initialPage: _currentIndex,
            viewportFraction: 0.9,
          );
        });
        _extractColors(getCurrentTrack());
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController?.dispose();
    _pageController = null;
    _colorAnimationController.dispose();
    super.dispose();
  }

  // Extrait les couleurs dominantes de l'image
  Future<void> _extractColors(Track track) async {
    try {
      final PaletteGenerator paletteGenerator =
          await PaletteGenerator.fromImageProvider(
            NetworkImage(track.coverUrl),
            size: const Size(200, 200),
            maximumColorCount: 20,
          );

      if (mounted) {
        final newDominantColor =
            paletteGenerator.dominantColor?.color ?? const Color(0xFF4A4A4A);
        final newVibrantColor =
            paletteGenerator.vibrantColor?.color ?? const Color(0xFF1DB954);

        // Animer la transition de couleur
        _colorAnimation =
            ColorTween(
              begin: _dominantColor,
              end: _darkenColor(newDominantColor, 0.3),
            ).animate(
              CurvedAnimation(
                parent: _colorAnimationController,
                curve: Curves.easeInOut,
              ),
            );

        _colorAnimationController.forward(from: 0.0);

        setState(() {
          _dominantColor = _darkenColor(newDominantColor, 0.3);
          _vibrantColor = newVibrantColor;
          _isLoadingColors = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingColors = false;
        });
      }
    }
  }

  // Assombrit une couleur
  Color _darkenColor(Color color, double amount) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final darkened = hsl.withLightness(
      (hsl.lightness * (1 - amount)).clamp(0.0, 1.0),
    );
    return darkened.toColor();
  }

  // Éclaircit une couleur
  Color _lightenColor(Color color, double amount) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final lightened = hsl.withLightness(
      (hsl.lightness + (1 - hsl.lightness) * amount).clamp(0.0, 1.0),
    );
    return lightened.toColor();
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _startTimer();
      } else {
        _timer?.cancel();
      }
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_currentPosition <
              getCurrentTrack().duration.inSeconds.toDouble()) {
            _currentPosition++;
          } else {
            _nextTrack();
          }
        });
      }
    });
  }

  Track getCurrentTrack() {
    return widget.playlist[_currentIndex];
  }

  void _previousTrack() {
    if (_currentIndex > 0 && _pageController != null) {
      _pageController!.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _nextTrack() {
    if (_currentIndex < widget.playlist.length - 1 && _pageController != null) {
      _pageController!.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      setState(() {
        _isPlaying = false;
        _currentPosition = 0;
        _timer?.cancel();
      });
    }
  }

  String _formatDuration(double seconds) {
    final duration = Duration(seconds: seconds.toInt());
    final minutes = duration.inMinutes;
    final secs = duration.inSeconds % 60;
    return '$minutes:${secs.toString().padLeft(2, '0')}';
  }

  String _formatRemainingTime(double seconds) {
    final remaining = getCurrentTrack().duration.inSeconds - seconds.toInt();
    final duration = Duration(seconds: remaining);
    final minutes = duration.inMinutes;
    final secs = duration.inSeconds % 60;
    return '-$minutes:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _colorAnimationController,
        builder: (context, child) {
          final backgroundColor = _colorAnimation?.value ?? _dominantColor;

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  backgroundColor,
                  _darkenColor(backgroundColor, 0.4),
                  Colors.black,
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  _buildTopBar(),
                  const SizedBox(height: 20),
                  Expanded(
                    child: _pageController == null
                        ? _buildLoadingCover()
                        : _buildCoverArtCarousel(),
                  ),
                  const SizedBox(height: 30),
                  _buildTrackInfo(),
                  const SizedBox(height: 30),
                  _buildProgressBar(),
                  const SizedBox(height: 40),
                  _buildControls(),
                  const SizedBox(height: 30),
                  _buildVolumeControl(),
                  const SizedBox(height: 20),
                  _buildBottomActions(),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.keyboard_arrow_down,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
          Column(
            children: [
              const Text(
                'EN LECTURE',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.more_horiz,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingCover() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: _buildCoverArt(getCurrentTrack()),
      ),
    );
  }

  Widget _buildCoverArtCarousel() {
    if (_pageController == null) {
      return _buildLoadingCover();
    }

    return PageView.builder(
      controller: _pageController,
      onPageChanged: (index) {
        if (mounted) {
          setState(() {
            _currentIndex = index;
            _currentPosition = 0;
            _isLiked = getCurrentTrack().isLiked;
            if (_isPlaying) {
              _timer?.cancel();
              _startTimer();
            }
          });
          // Extraire les nouvelles couleurs
          _extractColors(getCurrentTrack());
        }
      },
      itemCount: widget.playlist.length,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: _pageController!,
          builder: (context, child) {
            double value = 1.0;
            if (_pageController!.position.haveDimensions) {
              value = _pageController!.page! - index;
              value = (1 - (value.abs() * 0.3)).clamp(0.7, 1.0);
            }
            return Center(
              child: Transform.scale(
                scale: value,
                child: Opacity(opacity: value, child: child),
              ),
            );
          },
          child: _buildCoverArt(widget.playlist[index]),
        );
      },
    );
  }

  Widget _buildCoverArt(Track track) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _vibrantColor.withOpacity(0.3),
                blurRadius: 40,
                spreadRadius: 10,
                offset: const Offset(0, 15),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Cover image
                Image.network(
                  track.coverUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            _dominantColor.withOpacity(0.3),
                            _dominantColor.withOpacity(0.1),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      ),
                    );
                  },
                ),

                // Visualizer overlay
                if (_isPlaying && track == getCurrentTrack())
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: _AudioVisualizer(
                      isPlaying: _isPlaying,
                      accentColor: _vibrantColor,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrackInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  getCurrentTrack().title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  getCurrentTrack().artist,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.7),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          GestureDetector(
            onTap: () {
              setState(() {
                _isLiked = !_isLiked;
              });
            },
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _isLiked ? Icons.favorite : Icons.favorite_border,
                color: _isLiked ? _vibrantColor : Colors.white,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
              activeTrackColor: _vibrantColor,
              inactiveTrackColor: Colors.white.withOpacity(0.2),
              thumbColor: Colors.white,
              overlayColor: _vibrantColor.withOpacity(0.2),
            ),
            child: Slider(
              value: _currentPosition,
              max: getCurrentTrack().duration.inSeconds.toDouble(),
              onChanged: (value) {
                setState(() {
                  _currentPosition = value;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDuration(_currentPosition),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  _formatRemainingTime(_currentPosition),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isShuffle = !_isShuffle;
              });
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _isShuffle
                    ? _vibrantColor.withOpacity(0.2)
                    : Colors.white.withOpacity(0.05),
                shape: BoxShape.circle,
                border: _isShuffle
                    ? Border.all(color: _vibrantColor, width: 1.5)
                    : null,
              ),
              child: Icon(
                Icons.shuffle,
                color: _isShuffle ? _vibrantColor : Colors.white,
                size: 22,
              ),
            ),
          ),
          GestureDetector(
            onTap: _previousTrack,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.skip_previous,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),
          GestureDetector(
            onTap: _togglePlay,
            child: Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [_lightenColor(_vibrantColor, 0.2), _vibrantColor],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: _vibrantColor.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(
                _isPlaying ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
                size: 40,
              ),
            ),
          ),
          GestureDetector(
            onTap: _nextTrack,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.skip_next, color: Colors.white, size: 32),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                _isRepeat = !_isRepeat;
              });
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _isRepeat
                    ? _vibrantColor.withOpacity(0.2)
                    : Colors.white.withOpacity(0.05),
                shape: BoxShape.circle,
                border: _isRepeat
                    ? Border.all(color: _vibrantColor, width: 1.5)
                    : null,
              ),
              child: Icon(
                Icons.repeat,
                color: _isRepeat ? _vibrantColor : Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVolumeControl() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        children: [
          Icon(
            Icons.volume_down,
            color: Colors.white.withOpacity(0.6),
            size: 22,
          ),
          Expanded(
            child: SliderTheme(
              data: SliderThemeData(
                trackHeight: 3,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                activeTrackColor: Colors.white,
                inactiveTrackColor: Colors.white.withOpacity(0.2),
                thumbColor: Colors.white,
                overlayColor: Colors.white.withOpacity(0.2),
              ),
              child: Slider(
                value: _volume,
                max: 100,
                onChanged: (value) {
                  setState(() {
                    _volume = value;
                  });
                },
              ),
            ),
          ),
          Icon(Icons.volume_up, color: Colors.white.withOpacity(0.6), size: 22),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: Icon(
              Icons.share_outlined,
              color: Colors.white.withOpacity(0.7),
              size: 24,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              Icons.airplay,
              color: Colors.white.withOpacity(0.7),
              size: 24,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              Icons.playlist_play,
              color: Colors.white.withOpacity(0.7),
              size: 26,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

// Widget du visualiseur audio
class _AudioVisualizer extends StatefulWidget {
  final bool isPlaying;
  final Color accentColor;

  const _AudioVisualizer({required this.isPlaying, required this.accentColor});

  @override
  State<_AudioVisualizer> createState() => _AudioVisualizerState();
}

class _AudioVisualizerState extends State<_AudioVisualizer>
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
          if (widget.isPlaying && mounted) {
            setState(() {
              for (int i = 0; i < _barHeights.length; i++) {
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
  void didUpdateWidget(_AudioVisualizer oldWidget) {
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
      height: 90,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withOpacity(0.6),
            Colors.black.withOpacity(0.85),
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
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
                height: 60 * _barHeights[index],
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      widget.accentColor.withOpacity(0.8),
                      widget.accentColor,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(2),
                  boxShadow: [
                    BoxShadow(
                      color: widget.accentColor.withOpacity(0.3),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
