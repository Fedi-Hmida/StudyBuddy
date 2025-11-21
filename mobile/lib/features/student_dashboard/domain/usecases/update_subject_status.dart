import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/subject.dart';
import '../repositories/subject_repository.dart';

class UpdateSubjectStatus implements UseCase<Subject, UpdateSubjectStatusParams> {
  final SubjectRepository repository;

  UpdateSubjectStatus(this.repository);

  @override
  Future<Either<Failure, Subject>> call(UpdateSubjectStatusParams params) async {
    return await repository.updateSubjectStatus(
      params.subjectId,
      params.status,
    );
  }
}

class UpdateSubjectStatusParams extends Equatable {
  final String subjectId;
  final String status;

  const UpdateSubjectStatusParams({
    required this.subjectId,
    required this.status,
  });

  @override
  List<Object> get props => [subjectId, status];
}
