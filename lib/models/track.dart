class Track {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String coverUrl;
  final Duration duration;
  final bool isLiked;
  final DateTime? releaseDate;

  Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.coverUrl,
    required this.duration,
    this.isLiked = false,
    this.releaseDate,
  });

  String get durationString {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  bool get isNew {
    if (releaseDate == null) return false;
    final now = DateTime.now();
    final difference = now.difference(releaseDate!);
    return difference.inDays <= 14; // Nouveau si moins de 14 jours
  }
}

class Playlist {
  final String id;
  final String name;
  final String coverUrl;
  final int trackCount;

  Playlist({
    required this.id,
    required this.name,
    required this.coverUrl,
    required this.trackCount,
  });
}
