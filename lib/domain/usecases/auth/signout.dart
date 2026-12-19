import 'package:spotify_app/core/usecase/usecase.dart';
import 'package:spotify_app/domain/repository/auth/auth.dart';
import 'package:spotify_app/service_locator.dart';

class SignoutUseCase implements Usecase<void, dynamic> {
  @override
  Future<void> call({params}) async {
    await sl<AuthRepository>().signout();
  }
}
