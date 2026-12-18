import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter/services.dart';
import 'package:spotify_app/data/models/song/song.dart';
import 'package:spotify_app/domain/entities/song/song.dart';

abstract class SongLocalService {
  Future<Either<String, List<SongEntity>>> getNewsSongs();

  Future<Either<String, List<SongEntity>>> getPlayList();
}

/// Reads songs from assets/data/songs.json, bundled with the app.
class SongLocalServiceImpl extends SongLocalService {
  static const _path = 'assets/data/songs.json';

  List<SongEntity>? _cache;

  Future<List<SongEntity>> _loadSongs() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString(_path);
    final list = jsonDecode(raw) as List<dynamic>;
    _cache = list
        .map((e) => SongModel.fromJson(e as Map<String, dynamic>).toEntity())
        .toList();
    return _cache!;
  }

  @override
  Future<Either<String, List<SongEntity>>> getNewsSongs() async {
    try {
      final songs = [...await _loadSongs()]
        ..sort((a, b) => b.releaseDate.compareTo(a.releaseDate));
      return Right(songs.take(5).toList());
    } catch (e) {
      return const Left('Could not load new releases.');
    }
  }

  @override
  Future<Either<String, List<SongEntity>>> getPlayList() async {
    try {
      final songs = [...await _loadSongs()]
        ..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
      return Right(songs);
    } catch (e) {
      return const Left('Could not load the playlist.');
    }
  }
}
