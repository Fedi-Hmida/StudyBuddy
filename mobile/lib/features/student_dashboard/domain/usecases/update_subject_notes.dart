import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/subject.dart';
import '../repositories/subject_repository.dart';

class UpdateSubjectNotes implements UseCase<Subject, UpdateSubjectNotesParams> {
  final SubjectRepository repository;

  UpdateSubjectNotes(this.repository);

  @override
  Future<Either<Failure, Subject>> call(UpdateSubjectNotesParams params) async {
    return await repository.updateSubjectNotes(
      params.subjectId,
      params.notes,
    );
  }
}

class UpdateSubjectNotesParams extends Equatable {
  final String subjectId;
  final String notes;

  const UpdateSubjectNotesParams({
    required this.subjectId,
    required this.notes,
  });

  @override
  List<Object> get props => [subjectId, notes];
}
