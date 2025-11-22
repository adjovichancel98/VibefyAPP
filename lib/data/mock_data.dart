import '../models/track.dart';

class MockData {
  static List<Track> getTracks() {
    return [
      // Artistes Africains
      Track(
        id: '1',
        title: 'Last Last',
        artist: 'Burna Boy',
        album: 'Love, Damini',
        coverUrl:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 2, seconds: 44),
        isLiked: true,
      ),
      Track(
        id: '2',
        title: 'Essence',
        artist: 'Wizkid ft. Tems',
        album: 'Made in Lagos',
        coverUrl:
            'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 4, seconds: 7),
        isLiked: true,
      ),
      Track(
        id: '3',
        title: 'Unavailable',
        artist: 'Davido ft. Musa Keys',
        album: 'Timeless',
        coverUrl:
            'https://images.unsplash.com/photo-1511379938547-c1f69419868d?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 23),
        isLiked: false,
      ),
      Track(
        id: '4',
        title: 'Waah',
        artist: 'Diamond Platnumz',
        album: 'First of All',
        coverUrl:
            'https://images.unsplash.com/photo-1493676304819-0d7a8d026dcf?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 45),
        isLiked: true,
      ),
      Track(
        id: '5',
        title: 'Johnny',
        artist: 'Yemi Alade',
        album: 'Mama Africa',
        coverUrl:
            'https://images.unsplash.com/photo-1506157786151-b8491531f063?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 15),
        isLiked: false,
      ),
      Track(
        id: '6',
        title: 'Somebody\'s Son',
        artist: 'Tiwa Savage ft. Brandy',
        album: 'Water & Garri',
        coverUrl:
            'https://images.unsplash.com/photo-1508700115892-45ecd05ae2ad?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 31),
        isLiked: true,
      ),
      Track(
        id: '7',
        title: 'Kwetu',
        artist: 'Sauti Sol ft. Bensoul',
        album: 'Midnight Train',
        coverUrl:
            'https://images.unsplash.com/photo-1499415479124-43c32433a620?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 54),
        isLiked: false,
      ),
      Track(
        id: '8',
        title: 'Ni Wewe',
        artist: 'Harmonize',
        album: 'Afro East',
        coverUrl:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 4, seconds: 12),
        isLiked: true,
      ),
      Track(
        id: '9',
        title: 'Jerusalema',
        artist: 'Master KG ft. Nomcebo',
        album: 'Jerusalema',
        coverUrl:
            'https://images.unsplash.com/photo-1516280440614-37939bbacd81?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 33),
        isLiked: true,
      ),
      Track(
        id: '10',
        title: 'Peru',
        artist: 'Fireboy DML',
        album: 'Playboy',
        coverUrl:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 2, seconds: 51),
        isLiked: false,
      ),
      Track(
        id: '11',
        title: 'Ku Lo Sa',
        artist: 'Oxlade',
        album: 'Eclipse',
        coverUrl:
            'https://images.unsplash.com/photo-1511379938547-c1f69419868d?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 18),
        isLiked: true,
      ),
      Track(
        id: '12',
        title: 'Finesse',
        artist: 'Pheelz ft. BNXN',
        album: 'Single',
        coverUrl:
            'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 2, seconds: 54),
        isLiked: true,
      ),
      Track(
        id: '13',
        title: 'Calm Down',
        artist: 'Rema',
        album: 'Rave & Roses',
        coverUrl:
            'https://images.unsplash.com/photo-1506157786151-b8491531f063?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 59),
        isLiked: true,
      ),
      Track(
        id: '14',
        title: 'Sungba',
        artist: 'Asake',
        album: 'Mr Money With The Vibe',
        coverUrl:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 8),
        isLiked: false,
      ),
      Track(
        id: '15',
        title: 'Buga',
        artist: 'Kizz Daniel',
        album: 'Buga',
        coverUrl:
            'https://images.unsplash.com/photo-1499415479124-43c32433a620?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 2, seconds: 47),
        isLiked: true,
      ),
      // Artistes internationaux
      Track(
        id: '16',
        title: 'Blinding Lights',
        artist: 'The Weeknd',
        album: 'After Hours',
        coverUrl:
            'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 20),
        isLiked: false,
      ),
      Track(
        id: '17',
        title: 'Levitating',
        artist: 'Dua Lipa',
        album: 'Future Nostalgia',
        coverUrl:
            'https://images.unsplash.com/photo-1506157786151-b8491531f063?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 23),
        isLiked: true,
      ),
      Track(
        id: '18',
        title: 'As It Was',
        artist: 'Harry Styles',
        album: 'Harry\'s House',
        coverUrl:
            'https://images.unsplash.com/photo-1511379938547-c1f69419868d?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 2, seconds: 47),
        isLiked: false,
      ),
    ];
  }

  // Nouvelles sorties du vendredi
  static List<Track> getFridayReleases() {
    return [
      Track(
        id: 'f1',
        title: 'City Boys',
        artist: 'Burna Boy ft. Chris Brown',
        album: 'I Told Them...',
        coverUrl:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 45),
        isLiked: false,
        releaseDate: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Track(
        id: 'f2',
        title: 'IDK',
        artist: 'Davido ft. Lojay',
        album: 'Timeless',
        coverUrl:
            'https://images.unsplash.com/photo-1511379938547-c1f69419868d?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 12),
        isLiked: true,
        releaseDate: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Track(
        id: 'f3',
        title: 'Nwa Baby',
        artist: 'Davido ft. Lojay',
        album: 'Timeless',
        coverUrl:
            'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 4, seconds: 8),
        isLiked: false,
        releaseDate: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Track(
        id: 'f4',
        title: 'Organise',
        artist: 'Asake ft. Olamide',
        album: 'Work of Art',
        coverUrl:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 23),
        isLiked: true,
        releaseDate: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Track(
        id: 'f5',
        title: 'Lonely At The Top',
        artist: 'Asake',
        album: 'Work of Art',
        coverUrl:
            'https://images.unsplash.com/photo-1506157786151-b8491531f063?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 56),
        isLiked: false,
        releaseDate: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];
  }

  // Top nouveautés
  static List<Track> getTopNewReleases() {
    return [
      Track(
        id: 'n1',
        title: 'Water',
        artist: 'Tyla',
        album: 'Tyla',
        coverUrl:
            'https://images.unsplash.com/photo-1506157786151-b8491531f063?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 20),
        isLiked: true,
        releaseDate: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Track(
        id: 'n2',
        title: 'Commas',
        artist: 'Ayra Starr',
        album: 'The Year I Turned 21',
        coverUrl:
            'https://images.unsplash.com/photo-1508700115892-45ecd05ae2ad?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 2, seconds: 58),
        isLiked: true,
        releaseDate: DateTime.now().subtract(const Duration(days: 7)),
      ),
      Track(
        id: 'n3',
        title: 'Ohema',
        artist: 'Stonebwoy',
        album: '5th Dimension',
        coverUrl:
            'https://images.unsplash.com/photo-1499415479124-43c32433a620?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 42),
        isLiked: false,
        releaseDate: DateTime.now().subtract(const Duration(days: 10)),
      ),
      Track(
        id: 'n4',
        title: 'Abena',
        artist: 'Stonebwoy ft. Tiwa Savage',
        album: '5th Dimension',
        coverUrl:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 15),
        isLiked: true,
        releaseDate: DateTime.now().subtract(const Duration(days: 10)),
      ),
      Track(
        id: 'n5',
        title: 'Rush',
        artist: 'Ayra Starr',
        album: 'Rush',
        coverUrl:
            'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 3, seconds: 12),
        isLiked: true,
        releaseDate: DateTime.now().subtract(const Duration(days: 14)),
      ),
      Track(
        id: 'n6',
        title: 'People',
        artist: 'Libianca',
        album: 'Walk Away',
        coverUrl:
            'https://images.unsplash.com/photo-1511379938547-c1f69419868d?w=400&h=400&fit=crop',
        duration: const Duration(minutes: 2, seconds: 51),
        isLiked: false,
        releaseDate: DateTime.now().subtract(const Duration(days: 12)),
      ),
    ];
  }

  static List<Playlist> getPlaylists() {
    return [
      Playlist(
        id: '1',
        name: 'Afrobeats Vibes',
        coverUrl:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
        trackCount: 50,
      ),
      Playlist(
        id: '2',
        name: 'Naija Hits',
        coverUrl:
            'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&h=400&fit=crop',
        trackCount: 45,
      ),
      Playlist(
        id: '3',
        name: 'East African Grooves',
        coverUrl:
            'https://images.unsplash.com/photo-1499415479124-43c32433a620?w=400&h=400&fit=crop',
        trackCount: 32,
      ),
      Playlist(
        id: '4',
        name: 'Amapiano Nation',
        coverUrl:
            'https://images.unsplash.com/photo-1516280440614-37939bbacd81?w=400&h=400&fit=crop',
        trackCount: 38,
      ),
      Playlist(
        id: '5',
        name: 'African Legends',
        coverUrl:
            'https://images.unsplash.com/photo-1493676304819-0d7a8d026dcf?w=400&h=400&fit=crop',
        trackCount: 25,
      ),
    ];
  }
}
