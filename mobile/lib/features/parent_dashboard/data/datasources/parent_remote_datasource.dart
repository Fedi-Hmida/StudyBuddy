import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../student_dashboard/data/models/subject_model.dart';
import '../models/analytics_model.dart';
import '../models/child_model.dart';

/// Abstract interface for parent dashboard remote data source
abstract class ParentRemoteDataSource {
  Future<List<ChildModel>> getChildren();
  Future<List<SubjectModel>> getChildSubjects(String childId);
  Future<SubjectModel> addSubjectForChild({
    required String childId,
    required String name,
    String? description,
    required String priority,
    double? estimatedHours,
  });
  Future<SubjectModel> updateSubject({
    required String subjectId,
    String? name,
    String? description,
    String? status,
    String? priority,
    DateTime? deadline,
    double? estimatedHours,
    double? actualHours,
  });
  Future<void> deleteSubject(String subjectId);
  Future<AnalyticsModel> getChildAnalytics(String childId);
  Future<String> generateLinkRequest();
  Future<void> approveLinkRequest(String code);
}

/// Implementation of parent dashboard remote data source using Dio
class ParentRemoteDataSourceImpl implements ParentRemoteDataSource {
  final Dio dio;

  ParentRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ChildModel>> getChildren() async {
    try {
      final response = await dio.get(ApiEndpoints.children);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ChildModel.fromJson(json)).toList();
      } else {
        throw ServerException(
            response.data['message'] ?? 'Failed to fetch children');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
            e.response!.data['message'] ?? 'Failed to fetch children');
      } else {
        throw NetworkException('Network error: ${e.message}');
      }
    }
  }

  @override
  Future<List<SubjectModel>> getChildSubjects(String childId) async {
    try {
      final response = await dio.get(ApiEndpoints.getSubjects(childId));

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => SubjectModel.fromJson(json)).toList();
      } else {
        throw ServerException(
            response.data['message'] ?? 'Failed to fetch child subjects');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
            e.response!.data['message'] ?? 'Failed to fetch child subjects');
      } else {
        throw NetworkException('Network error: ${e.message}');
      }
    }
  }

  @override
  Future<SubjectModel> addSubjectForChild({
    required String childId,
    required String name,
    String? description,
    required String priority,
    double? estimatedHours,
  }) async {
    try {
      final data = {
        'studentId': childId,
        'name': name,
        if (description != null) 'description': description,
        'priority': priority,
        if (estimatedHours != null) 'estimatedHours': estimatedHours,
      };

      final response = await dio.post(
        ApiEndpoints.createSubject,
        data: data,
      );

      if (response.statusCode == 201) {
        return SubjectModel.fromJson(response.data);
      } else {
        throw ServerException(
            response.data['message'] ?? 'Failed to create subject');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
            e.response!.data['message'] ?? 'Failed to create subject');
      } else {
        throw NetworkException('Network error: ${e.message}');
      }
    }
  }

  @override
  Future<SubjectModel> updateSubject({
    required String subjectId,
    String? name,
    String? description,
    String? status,
    String? priority,
    DateTime? deadline,
    double? estimatedHours,
    double? actualHours,
  }) async {
    try {
      final data = <String, dynamic>{};
      if (name != null) data['name'] = name;
      if (description != null) data['description'] = description;
      if (status != null) data['status'] = status;
      if (priority != null) data['priority'] = priority;
      if (deadline != null) data['deadline'] = deadline.toIso8601String();
      if (estimatedHours != null) data['estimatedHours'] = estimatedHours;
      if (actualHours != null) data['actualHours'] = actualHours;

      final response = await dio.put(
        ApiEndpoints.updateSubject(subjectId),
        data: data,
      );

      if (response.statusCode == 200) {
        return SubjectModel.fromJson(response.data);
      } else {
        throw ServerException(
            response.data['message'] ?? 'Failed to update subject');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
            e.response!.data['message'] ?? 'Failed to update subject');
      } else {
        throw NetworkException('Network error: ${e.message}');
      }
    }
  }

  @override
  Future<void> deleteSubject(String subjectId) async {
    try {
      final response = await dio.delete(ApiEndpoints.deleteSubject(subjectId));

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerException(
            response.data['message'] ?? 'Failed to delete subject');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
            e.response!.data['message'] ?? 'Failed to delete subject');
      } else {
        throw NetworkException('Network error: ${e.message}');
      }
    }
  }

  @override
  Future<AnalyticsModel> getChildAnalytics(String childId) async {
    try {
      final response = await dio.get(ApiEndpoints.getAnalytics(childId));

      if (response.statusCode == 200) {
        return AnalyticsModel.fromJson(response.data);
      } else {
        throw ServerException(
            response.data['message'] ?? 'Failed to fetch analytics');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
            e.response!.data['message'] ?? 'Failed to fetch analytics');
      } else {
        throw NetworkException('Network error: ${e.message}');
      }
    }
  }

  @override
  Future<String> generateLinkRequest() async {
    try {
      final response = await dio.post(ApiEndpoints.linkRequest);

      if (response.statusCode == 201 || response.statusCode == 200) {
        return response.data['code'] as String;
      } else {
        throw ServerException(
            response.data['message'] ?? 'Failed to generate link request');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
            e.response!.data['message'] ?? 'Failed to generate link request');
      } else {
        throw NetworkException('Network error: ${e.message}');
      }
    }
  }

  @override
  Future<void> approveLinkRequest(String code) async {
    try {
      final response = await dio.post(
        ApiEndpoints.approveLink,
        data: {'code': code},
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(
            response.data['message'] ?? 'Failed to approve link request');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw ServerException(
            e.response!.data['message'] ?? 'Failed to approve link request');
      } else {
        throw NetworkException('Network error: ${e.message}');
      }
    }
  }
}
