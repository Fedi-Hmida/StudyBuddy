import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/subject.dart';
import '../../domain/repositories/subject_repository.dart';
import '../datasources/subject_remote_datasource.dart';

class SubjectRepositoryImpl implements SubjectRepository {
  final SubjectRemoteDataSource remoteDataSource;

  SubjectRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Subject>>> getSubjects(
    String studentId, {
    String? status,
  }) async {
    try {
      final subjects = await remoteDataSource.getSubjects(
        studentId,
        status: status,
      );
      return Right(subjects);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Subject>> addSubject({
    required String name,
    String? description,
    required String priority,
    double? estimatedHours,
  }) async {
    try {
      final subject = await remoteDataSource.addSubject(
        name: name,
        description: description,
        priority: priority,
        estimatedHours: estimatedHours,
      );
      return Right(subject);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Subject>> updateSubjectStatus(
    String subjectId,
    String status,
  ) async {
    try {
      final subject = await remoteDataSource.updateSubjectStatus(
        subjectId,
        status,
      );
      return Right(subject);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Subject>> updateSubjectNotes(
    String subjectId,
    String notes,
  ) async {
    try {
      final subject = await remoteDataSource.updateSubjectNotes(
        subjectId,
        notes,
      );
      return Right(subject);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Subject>> getSubjectDetail(String subjectId) async {
    try {
      final subject = await remoteDataSource.getSubjectDetail(subjectId);
      return Right(subject);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getSubjectHistory(
    String subjectId,
  ) async {
    try {
      final history = await remoteDataSource.getSubjectHistory(subjectId);
      return Right(history);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
