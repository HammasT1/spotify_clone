import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/domain/usecases/song/get_play_list.dart';
import 'package:spotify_app/presentation/home/bloc/songs_state.dart';
import 'package:spotify_app/service_locator.dart';

class PlayListCubit extends Cubit<SongsState> {
  PlayListCubit() : super(SongsLoading());

  Future<void> getPlayList() async {
    emit(SongsLoading());
    final result = await sl<GetPlayListUseCase>().call();
    result.fold(
      (message) => emit(SongsLoadFailure(message)),
      (songs) => emit(SongsLoaded(songs)),
    );
  }
}
