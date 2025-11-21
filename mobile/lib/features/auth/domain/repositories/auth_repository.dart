import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, Map<String, dynamic>>> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
    String? grade,
  });

  Future<Either<Failure, Map<String, dynamic>>> signIn({
    required String email,
    required String password,
  });

  Future<Either<Failure, Unit>> logout();

  Future<Either<Failure, String>> refreshToken(String refreshToken);

  Future<Either<Failure, User>> getCurrentUser();
}
