import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify_app/data/models/auth/create_user_req.dart';
import 'package:spotify_app/data/models/auth/signin_user_req.dart';
import 'package:spotify_app/domain/entities/auth/user.dart';

abstract class AuthFirebaseService {
  Future<Either> signup(CreateUserReq createUserReq);

  Future<Either> signin(SigninUserReq signinUserReq);

  Future<Either<String, UserEntity>> getUser();

  Future<void> signout();
}

class AuthFirebaseServiceImpl extends AuthFirebaseService {
  @override
  Future<Either> signin(SigninUserReq signinUserReq) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: signinUserReq.email,
        password: signinUserReq.password,
      );

      return const Right('Signin was Successful');
    } on FirebaseAuthException catch (e) {
      String message = '';

      if (e.code == 'invalid-email') {
        message = 'Not user found for that email';
      } else if (e.code == 'invalid-credential') {
        message = 'Wrong password provided for that password.';
      }

      return Left(message);
    }
  }

  @override
  Future<Either> signup(CreateUserReq createUserReq) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: createUserReq.email,
            password: createUserReq.password,
          );

      // Save the full name on the account so the profile page can show it.
      await credential.user?.updateDisplayName(createUserReq.fullName.trim());

      return Right('Signup was Successful');
    } on FirebaseAuthException catch (e) {
      String message = '';

      if (e.code == 'weak-password') {
        message = 'The password provided is too weak';
      } else if (e.code == 'email-already-in-use') {
        message = 'An Account already exists with that email.';
      }

      return Left(message);
    }
  }

  @override
  Future<Either<String, UserEntity>> getUser() async {
    final current = FirebaseAuth.instance.currentUser;
    if (current == null) return const Left('You are not signed in.');
    User user = current;

    // Refresh so a name saved right after sign-up shows up. If there is no
    // internet, fall back to the copy already on the device.
    try {
      await user.reload();
      user = FirebaseAuth.instance.currentUser ?? user;
    } catch (_) {}

    return Right(
      UserEntity(
        userId: user.uid,
        fullName: user.displayName,
        email: user.email,
      ),
    );
  }

  @override
  Future<void> signout() async {
    await FirebaseAuth.instance.signOut();
  }
}
