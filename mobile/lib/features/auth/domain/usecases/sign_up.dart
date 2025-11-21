import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/auth_repository.dart';

class SignUp {
  final AuthRepository repository;

  SignUp(this.repository);

  Future<Either<Failure, Map<String, dynamic>>> call({
    required String name,
    required String email,
    required String password,
    required String role,
    String? grade,
  }) async {
    return await repository.signUp(
      name: name,
      email: email,
      password: password,
      role: role,
      grade: grade,
    );
  }
}
