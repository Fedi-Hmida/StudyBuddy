import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/subject.dart';
import '../repositories/subject_repository.dart';

class GetSubjectDetail implements UseCase<Subject, GetSubjectDetailParams> {
  final SubjectRepository repository;

  GetSubjectDetail(this.repository);

  @override
  Future<Either<Failure, Subject>> call(GetSubjectDetailParams params) async {
    return await repository.getSubjectDetail(params.subjectId);
  }
}

class GetSubjectDetailParams extends Equatable {
  final String subjectId;

  const GetSubjectDetailParams({required this.subjectId});

  @override
  List<Object> get props => [subjectId];
}
