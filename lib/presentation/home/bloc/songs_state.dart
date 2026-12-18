import 'package:spotify_app/domain/entities/song/song.dart';

abstract class SongsState {}

class SongsLoading extends SongsState {}

class SongsLoaded extends SongsState {
  final List<SongEntity> songs;
  SongsLoaded(this.songs);
}

class SongsLoadFailure extends SongsState {
  final String message;
  SongsLoadFailure(this.message);
}
