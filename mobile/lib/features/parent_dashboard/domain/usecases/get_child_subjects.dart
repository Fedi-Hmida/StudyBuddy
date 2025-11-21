import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../student_dashboard/domain/entities/subject.dart';
import '../repositories/parent_repository.dart';

/// Use case for getting all subjects for a specific child
class GetChildSubjects implements UseCase<List<Subject>, GetChildSubjectsParams> {
  final ParentRepository repository;

  GetChildSubjects(this.repository);

  @override
  Future<Either<Failure, List<Subject>>> call(GetChildSubjectsParams params) async {
    return await repository.getChildSubjects(params.childId);
  }
}

/// Parameters for GetChildSubjects use case
class GetChildSubjectsParams extends Equatable {
  final String childId;

  const GetChildSubjectsParams({required this.childId});

  @override
  List<Object?> get props => [childId];
}
