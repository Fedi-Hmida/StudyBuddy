import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/subject.dart';

abstract class SubjectRepository {
  Future<Either<Failure, List<Subject>>> getSubjects(
    String studentId, {
    String? status,
  });

  Future<Either<Failure, Subject>> addSubject({
    required String name,
    String? description,
    required String priority,
    double? estimatedHours,
  });

  Future<Either<Failure, Subject>> updateSubjectStatus(
    String subjectId,
    String status,
  );

  Future<Either<Failure, Subject>> updateSubjectNotes(
    String subjectId,
    String notes,
  );

  Future<Either<Failure, Subject>> getSubjectDetail(String subjectId);

  Future<Either<Failure, List<Map<String, dynamic>>>> getSubjectHistory(
    String subjectId,
  );
}
