import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../student_dashboard/domain/entities/subject.dart';
import '../repositories/parent_repository.dart';

/// Use case for updating a subject (full CRUD access for parents)
class UpdateSubject implements UseCase<Subject, UpdateSubjectParams> {
  final ParentRepository repository;

  UpdateSubject(this.repository);

  @override
  Future<Either<Failure, Subject>> call(UpdateSubjectParams params) async {
    return await repository.updateSubject(
      subjectId: params.subjectId,
      name: params.name,
      description: params.description,
      status: params.status,
      priority: params.priority,
      deadline: params.deadline,
      estimatedHours: params.estimatedHours,
      actualHours: params.actualHours,
    );
  }
}

/// Parameters for UpdateSubject use case
/// All fields except subjectId are optional - only update what's provided
class UpdateSubjectParams extends Equatable {
  final String subjectId;
  final String? name;
  final String? description;
  final String? status;
  final String? priority;
  final DateTime? deadline;
  final double? estimatedHours;
  final double? actualHours;

  const UpdateSubjectParams({
    required this.subjectId,
    this.name,
    this.description,
    this.status,
    this.priority,
    this.deadline,
    this.estimatedHours,
    this.actualHours,
  });

  @override
  List<Object?> get props => [
        subjectId,
        name,
        description,
        status,
        priority,
        deadline,
        estimatedHours,
        actualHours,
      ];
}
