import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../student_dashboard/domain/entities/subject.dart';
import '../entities/analytics.dart';
import '../entities/child.dart';

/// Repository interface for parent dashboard operations
/// Defines contracts for all parent-specific data operations
abstract class ParentRepository {
  /// Get all children linked to the parent
  /// Returns: Either<Failure, List<Child>>
  /// API: GET /api/users/children
  Future<Either<Failure, List<Child>>> getChildren();

  /// Get all subjects for a specific child
  /// [childId]: The student/child user ID
  /// Returns: Either<Failure, List<Subject>>
  /// API: GET /api/subjects/:studentId
  Future<Either<Failure, List<Subject>>> getChildSubjects(String childId);

  /// Create a new subject for a child
  /// [childId]: The student/child user ID
  /// [name]: Subject name (required, 3-100 chars)
  /// [description]: Subject description (optional, max 500 chars)
  /// [priority]: Priority level ('low', 'medium', 'high')
  /// [estimatedHours]: Estimated hours to complete (optional)
  /// Returns: Either<Failure, Subject>
  /// API: POST /api/subjects
  Future<Either<Failure, Subject>> addSubjectForChild({
    required String childId,
    required String name,
    String? description,
    required String priority,
    double? estimatedHours,
  });

  /// Update an existing subject (full CRUD access for parents)
  /// [subjectId]: The subject ID to update
  /// [name]: Updated subject name (optional)
  /// [description]: Updated description (optional)
  /// [status]: Updated status ('todo', 'doing', 'done') (optional)
  /// [priority]: Updated priority (optional)
  /// [deadline]: Updated deadline (optional)
  /// [estimatedHours]: Updated estimated hours (optional)
  /// [actualHours]: Updated actual hours (optional)
  /// Returns: Either<Failure, Subject>
  /// API: PUT /api/subjects/:id
  Future<Either<Failure, Subject>> updateSubject({
    required String subjectId,
    String? name,
    String? description,
    String? status,
    String? priority,
    DateTime? deadline,
    double? estimatedHours,
    double? actualHours,
  });

  /// Delete a subject (parent-only permission)
  /// [subjectId]: The subject ID to delete
  /// Returns: Either<Failure, void>
  /// API: DELETE /api/subjects/:id
  Future<Either<Failure, void>> deleteSubject(String subjectId);

  /// Get analytics data for a specific child
  /// [childId]: The student/child user ID
  /// Returns: Either<Failure, Analytics>
  /// API: GET /api/analytics/:studentId
  Future<Either<Failure, Analytics>> getChildAnalytics(String childId);

  /// Generate a link request code for child linking
  /// Returns: Either<Failure, String> (the request code)
  /// API: POST /api/users/link-request
  Future<Either<Failure, String>> generateLinkRequest();

  /// Approve a child's link request using the code
  /// [code]: The link request code provided by the child
  /// Returns: Either<Failure, void>
  /// API: POST /api/users/approve-link
  Future<Either<Failure, void>> approveLinkRequest(String code);
}
