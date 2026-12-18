import 'package:spotify_app/domain/entities/song/song.dart';

class SongModel {
  final String id;
  final String title;
  final String artist;
  final num duration;
  final DateTime releaseDate;
  final String coverUrl;
  final String songUrl;

  SongModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.duration,
    required this.releaseDate,
    required this.coverUrl,
    required this.songUrl,
  });

  factory SongModel.fromJson(Map<String, dynamic> data) {
    return SongModel(
      id: data['id']?.toString() ?? '',
      title: data['title'] ?? '',
      artist: data['artist'] ?? '',
      duration: data['duration'] ?? 0,
      releaseDate:
          DateTime.tryParse(data['releaseDate'] ?? '') ?? DateTime(1970),
      coverUrl: data['coverUrl'] ?? '',
      songUrl: data['songUrl'] ?? '',
    );
  }

  SongEntity toEntity() {
    return SongEntity(
      id: id,
      title: title,
      artist: artist,
      duration: duration,
      releaseDate: releaseDate,
      coverUrl: coverUrl,
      songUrl: songUrl,
    );
  }
}
