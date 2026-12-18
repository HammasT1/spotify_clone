import 'package:dartz/dartz.dart';
import 'package:spotify_app/data/sources/song/song_local_service.dart';
import 'package:spotify_app/domain/entities/song/song.dart';
import 'package:spotify_app/domain/repository/song/song.dart';
import 'package:spotify_app/service_locator.dart';

class SongRepositoryImpl extends SongRepository {
  @override
  Future<Either<String, List<SongEntity>>> getNewsSongs() async {
    return await sl<SongLocalService>().getNewsSongs();
  }

  @override
  Future<Either<String, List<SongEntity>>> getPlayList() async {
    return await sl<SongLocalService>().getPlayList();
  }
}
