import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/subject.dart';
import '../repositories/subject_repository.dart';

class GetSubjects implements UseCase<List<Subject>, GetSubjectsParams> {
  final SubjectRepository repository;

  GetSubjects(this.repository);

  @override
  Future<Either<Failure, List<Subject>>> call(GetSubjectsParams params) async {
    return await repository.getSubjects(
      params.studentId,
      status: params.status,
    );
  }
}

class GetSubjectsParams extends Equatable {
  final String studentId;
  final String? status;

  const GetSubjectsParams({
    required this.studentId,
    this.status,
  });

  @override
  List<Object?> get props => [studentId, status];
}
