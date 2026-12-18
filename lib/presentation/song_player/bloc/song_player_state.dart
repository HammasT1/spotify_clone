import 'package:spotify_app/domain/entities/song/song.dart';

class SongPlayerState {
  final List<SongEntity> songs;
  final int index;
  final Duration position;
  final Duration duration;
  final bool isPlaying;
  final bool isLoading;
  final String? error;

  const SongPlayerState({
    required this.songs,
    required this.index,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.isPlaying = false,
    this.isLoading = false,
    this.error,
  });

  /// The current song, or null when nothing has been played yet.
  SongEntity? get song => songs.isEmpty ? null : songs[index];
  bool get hasNext => index < songs.length - 1;
  bool get hasPrevious => index > 0;

  SongPlayerState copyWith({
    int? index,
    Duration? position,
    Duration? duration,
    bool? isPlaying,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return SongPlayerState(
      songs: songs,
      index: index ?? this.index,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      isPlaying: isPlaying ?? this.isPlaying,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}
