import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:spotify_app/domain/entities/song/song.dart';
import 'package:spotify_app/presentation/song_player/bloc/song_player_state.dart';

/// One app-wide player, provided in main.dart, so music keeps playing while
/// the user moves between screens. The mini player and the full player page
/// both read from it.
class SongPlayerCubit extends Cubit<SongPlayerState> {
  final AudioPlayer _player = AudioPlayer();
  final List<StreamSubscription> _subscriptions = [];

  // Bumped on every load, so a slow load that finishes after the user has
  // already skipped to another song doesn't start playing the old one.
  int _loadId = 0;

  SongPlayerCubit() : super(const SongPlayerState(songs: [], index: 0)) {
    _subscriptions.addAll([
      _player.positionStream.listen((p) => emit(state.copyWith(position: p))),
      _player.durationStream.listen(
        (d) => emit(state.copyWith(duration: d ?? Duration.zero)),
      ),
      _player.playerStateStream.listen((s) {
        emit(state.copyWith(isPlaying: s.playing));
        if (s.processingState == ProcessingState.completed) _onCompleted();
      }),
    ]);
  }

  /// Plays songs[index], with [songs] as the queue for next/previous.
  /// Tapping the song that is already playing keeps it playing instead of
  /// restarting it.
  void playSongs(List<SongEntity> songs, int index) {
    final isSameSong =
        state.song?.id == songs[index].id && state.error == null;
    emit(SongPlayerState(
      songs: List.unmodifiable(songs),
      index: index,
      position: state.position,
      duration: state.duration,
      isPlaying: state.isPlaying,
      isLoading: isSameSong && state.isLoading,
    ));
    if (!isSameSong) _load(index);
  }

  /// Stops playback and clears the queue, which hides the mini player.
  Future<void> stop() async {
    _loadId++;
    await _player.stop();
    emit(const SongPlayerState(songs: [], index: 0));
  }

  Future<void> _load(int index) async {
    final loadId = ++_loadId;
    final song = state.songs[index];
    emit(state.copyWith(
      index: index,
      position: Duration.zero,
      duration: Duration(seconds: song.duration.round()),
      isLoading: true,
      clearError: true,
    ));
    await _player.stop();

    if (song.songUrl.isEmpty) {
      emit(state.copyWith(
        isLoading: false,
        error: 'No audio file for this song yet.',
      ));
      return;
    }

    try {
      if (song.songUrl.startsWith('http')) {
        await _player.setUrl(song.songUrl);
      } else {
        await _player.setAsset(song.songUrl);
      }
      if (loadId != _loadId || isClosed) return;
      emit(state.copyWith(isLoading: false));
      _player.play();
    } catch (e) {
      if (loadId != _loadId) return;
      emit(state.copyWith(isLoading: false, error: 'Could not play this song.'));
    }
  }

  void _onCompleted() {
    if (state.hasNext) {
      next();
    } else {
      _player.pause();
      _player.seek(Duration.zero);
    }
  }

  void togglePlay() {
    if (state.error != null || state.isLoading) return;
    _player.playing ? _player.pause() : _player.play();
  }

  void seek(Duration position) => _player.seek(position);

  void next() {
    if (state.hasNext) _load(state.index + 1);
  }

  void previous() {
    // Like most players: restart the song if more than 3 seconds in.
    if (state.position > const Duration(seconds: 3) || !state.hasPrevious) {
      _player.seek(Duration.zero);
    } else {
      _load(state.index - 1);
    }
  }

  @override
  void emit(SongPlayerState state) {
    if (!isClosed) super.emit(state);
  }

  @override
  Future<void> close() async {
    for (final s in _subscriptions) {
      await s.cancel();
    }
    await _player.dispose();
    return super.close();
  }
}
