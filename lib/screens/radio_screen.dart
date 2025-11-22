import 'package:flutter/material.dart';
import 'dart:math';
import '../models/track.dart';
import '../data/mock_data.dart';
import 'player_screen.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({Key? key}) : super(key: key);

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final List<Track> _allTracks = MockData.getTracks();
  final List<Track> _fridayReleases = MockData.getFridayReleases();
  final List<Track> _newReleases = MockData.getTopNewReleases();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05,
          vertical: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header avec animation
            _buildHeader(),

            SizedBox(height: screenHeight * 0.03),

            // Section "En vedette"
            const Text(
              'En vedette',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // Mix du jour (génération dynamique basée sur la date)
            _buildFeaturedRadioCard(
              context,
              'Mix du jour',
              'Personnalisé • ${_getDailyMixCount()} titres',
              Icons.auto_awesome,
              const LinearGradient(
                colors: [Color(0xFFFF6B35), Color(0xFFF7931E)],
              ),
              _generateDailyMix(),
            ),

            SizedBox(height: screenHeight * 0.03),

            // Section Radios thématiques
            const Text(
              'Radios thématiques',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // Découvertes de la semaine
            _buildRadioCard(
              context,
              'Découvertes de la semaine',
              'Nouveautés Afrobeats • ${_newReleases.length} titres',
              Icons.explore,
              const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              ),
              _newReleases,
            ),

            const SizedBox(height: 12),

            // Afrobeats Mix
            _buildRadioCard(
              context,
              'Afrobeats Fever',
              'Les meilleurs hits africains • ${_getAfrobeatsTracks().length} titres',
              Icons.music_note,
              const LinearGradient(
                colors: [Color(0xFF10B981), Color(0xFF059669)],
              ),
              _getAfrobeatsTracks(),
            ),

            const SizedBox(height: 12),

            // Chill Vibes
            _buildRadioCard(
              context,
              'Chill Vibes',
              'Détente et bien-être • ${_getChillTracks().length} titres',
              Icons.nightlight_round,
              const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
              ),
              _getChillTracks(),
            ),

            const SizedBox(height: 12),

            // Sorties récentes
            _buildRadioCard(
              context,
              'Sorties du vendredi',
              'Les dernières sorties • ${_fridayReleases.length} titres',
              Icons.new_releases,
              const LinearGradient(
                colors: [Color(0xFFEC4899), Color(0xFFF43F5E)],
              ),
              _fridayReleases,
            ),

            SizedBox(height: screenHeight * 0.03),

            // Section Radios par artiste
            const Text(
              'Radios par artiste',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // Burna Boy Radio
            _buildArtistRadioCard(
              context,
              'Radio Burna Boy',
              'Burna Boy et artistes similaires',
              'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
              _getArtistRadio('Burna Boy'),
            ),

            const SizedBox(height: 12),

            // Wizkid Radio
            _buildArtistRadioCard(
              context,
              'Radio Wizkid',
              'Wizkid et artistes similaires',
              'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&h=400&fit=crop',
              _getArtistRadio('Wizkid'),
            ),

            const SizedBox(height: 12),

            // Davido Radio
            _buildArtistRadioCard(
              context,
              'Radio Davido',
              'Davido et artistes similaires',
              'https://images.unsplash.com/photo-1511379938547-c1f69419868d?w=400&h=400&fit=crop',
              _getArtistRadio('Davido'),
            ),

            const SizedBox(height: 120), // Espace pour la bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Transform.rotate(
              angle: _animationController.value * 2 * pi,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1DB954), Color(0xFF1ED760)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1DB954).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.radio, color: Colors.white, size: 24),
              ),
            );
          },
        ),
        const SizedBox(width: 16),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Radio IA',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Découvre de nouvelles musiques',
                style: TextStyle(fontSize: 14, color: Colors.white54),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Génère un mix quotidien différent basé sur la date
  List<Track> _generateDailyMix() {
    final seed = DateTime.now().day;
    final random = Random(seed);
    final shuffled = List<Track>.from(_allTracks)..shuffle(random);
    return shuffled.take(10).toList();
  }

  int _getDailyMixCount() {
    return _generateDailyMix().length;
  }

  // Récupère les tracks Afrobeats
  List<Track> _getAfrobeatsTracks() {
    return _allTracks
        .where(
          (track) =>
              track.artist.contains('Burna Boy') ||
              track.artist.contains('Wizkid') ||
              track.artist.contains('Davido') ||
              track.artist.contains('Asake') ||
              track.artist.contains('Rema') ||
              track.artist.contains('Ayra Starr') ||
              track.artist.contains('Tyla'),
        )
        .toList();
  }

  // Récupère les tracks chill
  List<Track> _getChillTracks() {
    final random = Random(42);
    final shuffled = List<Track>.from(_allTracks)..shuffle(random);
    return shuffled.take(8).toList();
  }

  // Génère une radio basée sur un artiste
  List<Track> _getArtistRadio(String artistName) {
    final artistTracks = _allTracks
        .where((track) => track.artist.contains(artistName))
        .toList();

    final similarTracks = _allTracks
        .where(
          (track) =>
              !track.artist.contains(artistName) &&
              (track.artist.contains('Burna Boy') ||
                  track.artist.contains('Wizkid') ||
                  track.artist.contains('Davido') ||
                  track.artist.contains('Asake') ||
                  track.artist.contains('Rema')),
        )
        .take(5)
        .toList();

    return [...artistTracks, ...similarTracks];
  }

  // Card de radio en vedette (grande) - RESPONSIVE
  Widget _buildFeaturedRadioCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Gradient gradient,
    List<Track> playlist,
  ) {
    final screenHeight = MediaQuery.of(context).size.height;
    final cardHeight = screenHeight * 0.22; // 22% de la hauteur d'écran

    return GestureDetector(
      onTap: () {
        if (playlist.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  PlayerScreen(track: playlist.first, playlist: playlist),
            ),
          );
        }
      },
      child: Container(
        height: cardHeight.clamp(160.0, 200.0), // Min 160, Max 200
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Colors.black,
                    size: 24,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Card de radio standard - RESPONSIVE
  Widget _buildRadioCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Gradient gradient,
    List<Track> playlist,
  ) {
    return GestureDetector(
      onTap: () {
        if (playlist.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  PlayerScreen(track: playlist.first, playlist: playlist),
            ),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withOpacity(0.05),
              Colors.white.withOpacity(0.02),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF1DB954).withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF1DB954), width: 1.5),
              ),
              child: const Icon(
                Icons.play_arrow,
                color: Color(0xFF1DB954),
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Card de radio par artiste - RESPONSIVE
  Widget _buildArtistRadioCard(
    BuildContext context,
    String title,
    String subtitle,
    String imageUrl,
    List<Track> playlist,
  ) {
    return GestureDetector(
      onTap: () {
        if (playlist.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  PlayerScreen(track: playlist.first, playlist: playlist),
            ),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withOpacity(0.05),
              Colors.white.withOpacity(0.02),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Stack(
                  children: [
                    Image.network(
                      imageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[800],
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 30,
                          ),
                        );
                      },
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.3),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.radio,
                        color: Color(0xFF1DB954),
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          subtitle,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF1DB954).withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF1DB954), width: 1.5),
              ),
              child: const Icon(
                Icons.play_arrow,
                color: Color(0xFF1DB954),
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
