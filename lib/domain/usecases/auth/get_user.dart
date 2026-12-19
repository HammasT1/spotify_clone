import 'package:dartz/dartz.dart';
import 'package:spotify_app/core/usecase/usecase.dart';
import 'package:spotify_app/domain/entities/auth/user.dart';
import 'package:spotify_app/domain/repository/auth/auth.dart';
import 'package:spotify_app/service_locator.dart';

class GetUserUseCase implements Usecase<Either<String, UserEntity>, dynamic> {
  @override
  Future<Either<String, UserEntity>> call({params}) async {
    return await sl<AuthRepository>().getUser();
  }
}
