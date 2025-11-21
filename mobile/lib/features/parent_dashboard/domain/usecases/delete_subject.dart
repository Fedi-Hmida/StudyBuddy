import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/parent_repository.dart';

/// Use case for deleting a subject (parent-only permission)
class DeleteSubject implements UseCase<void, DeleteSubjectParams> {
  final ParentRepository repository;

  DeleteSubject(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteSubjectParams params) async {
    return await repository.deleteSubject(params.subjectId);
  }
}

/// Parameters for DeleteSubject use case
class DeleteSubjectParams extends Equatable {
  final String subjectId;

  const DeleteSubjectParams({required this.subjectId});

  @override
  List<Object?> get props => [subjectId];
}
