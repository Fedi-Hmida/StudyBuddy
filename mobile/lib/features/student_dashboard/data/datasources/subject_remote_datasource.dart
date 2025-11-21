import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/subject_model.dart';

abstract class SubjectRemoteDataSource {
  Future<List<SubjectModel>> getSubjects(String studentId, {String? status});
  Future<SubjectModel> addSubject({
    required String name,
    String? description,
    required String priority,
    double? estimatedHours,
  });
  Future<SubjectModel> updateSubjectStatus(String subjectId, String status);
  Future<SubjectModel> updateSubjectNotes(String subjectId, String notes);
  Future<SubjectModel> getSubjectDetail(String subjectId);
  Future<List<Map<String, dynamic>>> getSubjectHistory(String subjectId);
}

class SubjectRemoteDataSourceImpl implements SubjectRemoteDataSource {
  final Dio dio;

  SubjectRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<SubjectModel>> getSubjects(
    String studentId, {
    String? status,
  }) async {
    try {
      final queryParams = status != null ? {'status': status} : null;
      final response = await dio.get(
        ApiEndpoints.getSubjects(studentId),
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => SubjectModel.fromJson(json)).toList();
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to load subjects',
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Server error occurred',
        );
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<SubjectModel> addSubject({
    required String name,
    String? description,
    required String priority,
    double? estimatedHours,
  }) async {
    try {
      final response = await dio.post(
        ApiEndpoints.createSubject,
        data: {
          'name': name,
          if (description != null) 'description': description,
          'priority': priority,
          if (estimatedHours != null) 'estimatedHours': estimatedHours,
        },
      );

      if (response.statusCode == 201) {
        return SubjectModel.fromJson(response.data);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to create subject',
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Server error occurred',
        );
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<SubjectModel> updateSubjectStatus(
    String subjectId,
    String status,
  ) async {
    try {
      final response = await dio.patch(
        ApiEndpoints.updateSubjectStatus(subjectId),
        data: {'status': status},
      );

      if (response.statusCode == 200) {
        return SubjectModel.fromJson(response.data);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to update status',
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Server error occurred',
        );
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<SubjectModel> updateSubjectNotes(
    String subjectId,
    String notes,
  ) async {
    try {
      final response = await dio.patch(
        ApiEndpoints.updateSubject(subjectId),
        data: {'notes': notes},
      );

      if (response.statusCode == 200) {
        return SubjectModel.fromJson(response.data);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to update notes',
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Server error occurred',
        );
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<SubjectModel> getSubjectDetail(String subjectId) async {
    try {
      final response = await dio.get(
        ApiEndpoints.getSubjectDetail(subjectId),
      );

      if (response.statusCode == 200) {
        return SubjectModel.fromJson(response.data);
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to load subject detail',
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Server error occurred',
        );
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getSubjectHistory(
    String subjectId,
  ) async {
    try {
      final response = await dio.get(
        ApiEndpoints.getSubjectHistory(subjectId),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.cast<Map<String, dynamic>>();
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to load history',
        );
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
          e.response?.data['message'] ?? 'Server error occurred',
        );
      } else {
        throw ServerException('Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }
}
