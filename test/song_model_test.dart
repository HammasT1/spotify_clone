import 'package:flutter_test/flutter_test.dart';
import 'package:spotify_app/data/models/song/song.dart';

void main() {
  group('SongModel.fromJson', () {
    test('reads every field', () {
      final song = SongModel.fromJson({
        'id': 1,
        'title': 'Midnight Drive',
        'artist': 'Nova Lane',
        'duration': 214,
        'releaseDate': '2026-11-28',
        'coverUrl': 'assets/covers/a.jpg',
        'songUrl': 'assets/songs/a.mp3',
      }).toEntity();

      expect(song.id, '1');
      expect(song.title, 'Midnight Drive');
      expect(song.artist, 'Nova Lane');
      expect(song.duration, 214);
      expect(song.releaseDate, DateTime(2026, 11, 28));
      expect(song.songUrl, 'assets/songs/a.mp3');
    });

    test('falls back to safe defaults for missing fields', () {
      final song = SongModel.fromJson({}).toEntity();

      expect(song.title, '');
      expect(song.duration, 0);
      expect(song.releaseDate, DateTime(1970));
      expect(song.coverUrl, '');
    });
  });
}
