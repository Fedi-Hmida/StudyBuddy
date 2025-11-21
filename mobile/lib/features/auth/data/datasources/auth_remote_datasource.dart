import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
    String? grade,
  });

  Future<AuthResponseModel> signIn({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<String> refreshToken(String refreshToken);

  Future<UserModel> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<AuthResponseModel> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
    String? grade,
  }) async {
    try {
      final response = await dio.post(
        ApiEndpoints.signUp,
        data: {
          'name': name,
          'email': email,
          'password': password,
          'role': role,
          if (grade != null) 'grade': grade,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return AuthResponseModel.fromJson(response.data);
      } else {
        throw ServerException(response.data['message'] ?? 'Sign up failed');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Sign up failed',
        );
      } else {
        throw ServerException('Network error occurred');
      }
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }

  @override
  Future<AuthResponseModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        ApiEndpoints.signIn,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        return AuthResponseModel.fromJson(response.data);
      } else {
        throw ServerException(response.data['message'] ?? 'Sign in failed');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Sign in failed',
        );
      } else {
        throw ServerException('Network error occurred');
      }
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dio.post(ApiEndpoints.logout);
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Logout failed',
        );
      } else {
        throw ServerException('Network error occurred');
      }
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }

  @override
  Future<String> refreshToken(String refreshToken) async {
    try {
      final response = await dio.post(
        ApiEndpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );

      if (response.statusCode == 200) {
        return response.data['token'];
      } else {
        throw ServerException('Token refresh failed');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Token refresh failed',
        );
      } else {
        throw ServerException('Network error occurred');
      }
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await dio.get(ApiEndpoints.profile);

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data['user']);
      } else {
        throw ServerException('Failed to get user profile');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Failed to get user profile',
        );
      } else {
        throw ServerException('Network error occurred');
      }
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
}
