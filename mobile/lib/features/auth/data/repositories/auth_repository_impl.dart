import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final FlutterSecureStorage secureStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
  });

  @override
  Future<Either<Failure, Map<String, dynamic>>> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
    String? grade,
  }) async {
    try {
      final response = await remoteDataSource.signUp(
        name: name,
        email: email,
        password: password,
        role: role,
        grade: grade,
      );

      // Store tokens
      await secureStorage.write(key: 'auth_token', value: response.token);
      if (response.refreshToken != null) {
        await secureStorage.write(
          key: 'refresh_token',
          value: response.refreshToken,
        );
      }

      return Right({
        'user': response.user,
        'token': response.token,
      });
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.signIn(
        email: email,
        password: password,
      );

      // Store tokens
      await secureStorage.write(key: 'auth_token', value: response.token);
      if (response.refreshToken != null) {
        await secureStorage.write(
          key: 'refresh_token',
          value: response.refreshToken,
        );
      }

      return Right({
        'user': response.user,
        'token': response.token,
      });
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await remoteDataSource.logout();
      await secureStorage.delete(key: 'auth_token');
      await secureStorage.delete(key: 'refresh_token');
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, String>> refreshToken(String refreshToken) async {
    try {
      final newToken = await remoteDataSource.refreshToken(refreshToken);
      await secureStorage.write(key: 'auth_token', value: newToken);
      return Right(newToken);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final user = await remoteDataSource.getCurrentUser();
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
