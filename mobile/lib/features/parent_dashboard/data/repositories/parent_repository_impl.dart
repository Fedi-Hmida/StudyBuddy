import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../student_dashboard/domain/entities/subject.dart';
import '../../domain/entities/analytics.dart';
import '../../domain/entities/child.dart';
import '../../domain/repositories/parent_repository.dart';
import '../datasources/parent_remote_datasource.dart';

/// Implementation of ParentRepository
/// Converts datasource calls to Either<Failure, T> pattern
class ParentRepositoryImpl implements ParentRepository {
  final ParentRemoteDataSource remoteDataSource;

  ParentRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Child>>> getChildren() async {
    try {
      final children = await remoteDataSource.getChildren();
      return Right(children);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Subject>>> getChildSubjects(String childId) async {
    try {
      final subjects = await remoteDataSource.getChildSubjects(childId);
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
  Future<Either<Failure, Subject>> addSubjectForChild({
    required String childId,
    required String name,
    String? description,
    required String priority,
    double? estimatedHours,
  }) async {
    try {
      final subject = await remoteDataSource.addSubjectForChild(
        childId: childId,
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
  Future<Either<Failure, Subject>> updateSubject({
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
      final subject = await remoteDataSource.updateSubject(
        subjectId: subjectId,
        name: name,
        description: description,
        status: status,
        priority: priority,
        deadline: deadline,
        estimatedHours: estimatedHours,
        actualHours: actualHours,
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
  Future<Either<Failure, void>> deleteSubject(String subjectId) async {
    try {
      await remoteDataSource.deleteSubject(subjectId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Analytics>> getChildAnalytics(String childId) async {
    try {
      final analytics = await remoteDataSource.getChildAnalytics(childId);
      return Right(analytics);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, String>> generateLinkRequest() async {
    try {
      final code = await remoteDataSource.generateLinkRequest();
      return Right(code);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> approveLinkRequest(String code) async {
    try {
      await remoteDataSource.approveLinkRequest(code);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
