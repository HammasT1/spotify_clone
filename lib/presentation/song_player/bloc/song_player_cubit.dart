import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:spotify_app/domain/entities/song/song.dart';
import 'package:spotify_app/presentation/song_player/bloc/song_player_state.dart';

class SongPlayerCubit extends Cubit<SongPlayerState> {
  final AudioPlayer _player = AudioPlayer();
  final List<StreamSubscription> _subscriptions = [];

  // Bumped on every load, so a slow load that finishes after the user has
  // already skipped to another song doesn't start playing the old one.
  int _loadId = 0;

  SongPlayerCubit({required List<SongEntity> songs, required int startIndex})
    : super(SongPlayerState(songs: songs, index: startIndex)) {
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
    _load(startIndex);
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
