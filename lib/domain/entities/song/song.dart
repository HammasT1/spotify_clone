class SongEntity {
  final String id;
  final String title;
  final String artist;
  final num duration;
  final DateTime releaseDate;
  final String coverUrl;
  final String songUrl;

  SongEntity({
    required this.id,
    required this.title,
    required this.artist,
    required this.duration,
    required this.releaseDate,
    required this.coverUrl,
    required this.songUrl,
  });
}
