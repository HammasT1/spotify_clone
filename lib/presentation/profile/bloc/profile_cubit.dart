import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/domain/entities/auth/user.dart';
import 'package:spotify_app/domain/usecases/auth/get_user.dart';
import 'package:spotify_app/service_locator.dart';

abstract class ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final UserEntity user;
  ProfileLoaded(this.user);
}

class ProfileFailure extends ProfileState {
  final String message;
  ProfileFailure(this.message);
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileLoading());

  Future<void> getUser() async {
    emit(ProfileLoading());
    final result = await sl<GetUserUseCase>().call();
    result.fold(
      (message) => emit(ProfileFailure(message)),
      (user) => emit(ProfileLoaded(user)),
    );
  }
}
