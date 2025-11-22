import 'package:flutter/material.dart';
import 'dart:ui';
import '../models/track.dart';
import '../data/mock_data.dart';
import 'player_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({Key? key}) : super(key: key);

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _selectedTab = 0;
  bool _isGridView = false;
  String _sortBy = 'recent';

  final List<Track> _tracks = MockData.getTracks();
  final List<Playlist> _playlists = MockData.getPlaylists();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            _buildSortBar(),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Row(
        children: [
          // Avatar avec gradient
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF6B35), Color(0xFFF7931E)],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF6B35).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'C',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          const Text(
            'Bibliothèque',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          // Recherche
          _buildHeaderIcon(Icons.search, () {}),
          const SizedBox(width: 12),
          // Ajouter
          _buildHeaderIcon(Icons.add, () {}),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 26),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      height: 45,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildTabChip('Playlists', 0),
          _buildTabChip('Podcasts', 1),
          _buildTabChip('Albums', 2),
          _buildTabChip('Artistes', 3),
          _buildTabChip('Téléchargés', 4),
        ],
      ),
    );
  }

  Widget _buildTabChip(String label, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2A2A2A) : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSortBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Bouton de tri
          GestureDetector(
            onTap: _showSortOptions,
            child: Row(
              children: [
                const Icon(Icons.swap_vert, color: Colors.white, size: 20),
                const SizedBox(width: 6),
                Text(
                  _getSortLabel(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          // Toggle vue
          GestureDetector(
            onTap: () {
              setState(() {
                _isGridView = !_isGridView;
              });
            },
            child: Icon(
              _isGridView ? Icons.view_list : Icons.grid_view,
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  String _getSortLabel() {
    switch (_sortBy) {
      case 'recent':
        return 'Ajoutés récemment';
      case 'name':
        return 'Nom';
      case 'artist':
        return 'Artiste';
      default:
        return 'Ajoutés récemment';
    }
  }

  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Trier par',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildSortOption('Ajoutés récemment', 'recent'),
              _buildSortOption('Nom', 'name'),
              _buildSortOption('Artiste', 'artist'),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSortOption(String label, String value) {
    final isSelected = _sortBy == value;
    return ListTile(
      title: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.white70,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: Color(0xFF1DB954))
          : null,
      onTap: () {
        setState(() {
          _sortBy = value;
        });
        Navigator.pop(context);
      },
    );
  }

  Widget _buildContent() {
    // Vérifier s'il y a des items
    final items = _getItems();

    if (items.isEmpty) {
      return _buildEmptyState();
    }

    if (_isGridView) {
      return _buildGridView(items);
    } else {
      return _buildListView(items);
    }
  }

  Widget _buildEmptyState() {
    String message = '';
    IconData icon = Icons.music_note;

    switch (_selectedTab) {
      case 1:
        message = 'Aucun podcast';
        icon = Icons.podcasts_outlined;
        break;
      case 4:
        message = 'Aucun téléchargement';
        icon = Icons.download_outlined;
        break;
      default:
        message = 'Aucun élément';
        icon = Icons.music_note;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: Colors.white.withOpacity(0.2)),
          const SizedBox(height: 20),
          Text(
            message,
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  List<dynamic> _getItems() {
    switch (_selectedTab) {
      case 0: // Playlists
        return _playlists;
      case 1: // Podcasts
        return []; // Vide pour l'instant
      case 2: // Albums
        return _tracks;
      case 3: // Artistes
        return _tracks.take(6).toList();
      case 4: // Téléchargés
        return _tracks.take(5).toList();
      default:
        return _playlists;
    }
  }

  Widget _buildGridView(List<dynamic> items) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildGridItem(item);
      },
    );
  }

  Widget _buildListView(List<dynamic> items) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildListItem(item);
      },
    );
  }

  Widget _buildGridItem(dynamic item) {
    String imageUrl = '';
    String title = '';
    String subtitle = '';

    if (item is Playlist) {
      imageUrl = item.coverUrl;
      title = item.name;
      subtitle = 'Playlist • ${item.trackCount} titres';
    } else if (item is Track) {
      imageUrl = item.coverUrl;
      title = _selectedTab == 3 ? item.artist : item.title;
      subtitle = _selectedTab == 3 ? 'Artiste' : 'Single • ${item.artist}';
    }

    return GestureDetector(
      onTap: () {
        if (item is Track) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  PlayerScreen(track: item, playlist: _tracks),
            ),
          );
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  _selectedTab == 3 ? 100 : 8,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  _selectedTab == 3 ? 100 : 8,
                ),
                child: Image.network(imageUrl, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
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
    );
  }

  Widget _buildListItem(dynamic item) {
    String imageUrl = '';
    String title = '';
    String subtitle = '';
    IconData icon = Icons.queue_music;
    Color iconColor = const Color(0xFF1DB954);
    bool showIcon = true;

    if (item is Playlist) {
      imageUrl = item.coverUrl;
      title = item.name;
      subtitle = 'Playlist • ${item.trackCount} titres';
      icon = Icons.push_pin;
    } else if (item is Track) {
      imageUrl = item.coverUrl;

      if (_selectedTab == 3) {
        // Artistes
        title = item.artist;
        subtitle = 'Artiste';
        showIcon = false;
      } else if (_selectedTab == 4) {
        // Téléchargés
        title = item.title;
        subtitle = 'Album • ${item.artist}';
        icon = Icons.download_done;
      } else {
        // Albums
        title = item.title;
        subtitle = 'Album • ${item.artist}';
        icon = Icons.download_done;
      }
    }

    return GestureDetector(
      onTap: () {
        if (item is Track) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  PlayerScreen(track: item, playlist: _tracks),
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            // Cover image
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(_selectedTab == 3 ? 35 : 4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(_selectedTab == 3 ? 35 : 4),
                child: Image.network(imageUrl, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 12),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (showIcon) ...[
                        Icon(icon, color: iconColor, size: 14),
                        const SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          subtitle,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 13,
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
          ],
        ),
      ),
    );
  }
}
