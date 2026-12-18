import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/domain/usecases/song/get_news_songs.dart';
import 'package:spotify_app/presentation/home/bloc/songs_state.dart';
import 'package:spotify_app/service_locator.dart';

class NewsSongsCubit extends Cubit<SongsState> {
  NewsSongsCubit() : super(SongsLoading());

  Future<void> getNewsSongs() async {
    emit(SongsLoading());
    final result = await sl<GetNewsSongsUseCase>().call();
    result.fold(
      (message) => emit(SongsLoadFailure(message)),
      (songs) => emit(SongsLoaded(songs)),
    );
  }
}
