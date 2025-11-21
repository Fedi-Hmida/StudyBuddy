import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../student_dashboard/domain/entities/subject.dart';
import '../repositories/parent_repository.dart';

/// Use case for creating a new subject for a child
class AddSubjectForChild implements UseCase<Subject, AddSubjectForChildParams> {
  final ParentRepository repository;

  AddSubjectForChild(this.repository);

  @override
  Future<Either<Failure, Subject>> call(AddSubjectForChildParams params) async {
    return await repository.addSubjectForChild(
      childId: params.childId,
      name: params.name,
      description: params.description,
      priority: params.priority,
      estimatedHours: params.estimatedHours,
    );
  }
}

/// Parameters for AddSubjectForChild use case
class AddSubjectForChildParams extends Equatable {
  final String childId;
  final String name;
  final String? description;
  final String priority;
  final double? estimatedHours;

  const AddSubjectForChildParams({
    required this.childId,
    required this.name,
    this.description,
    required this.priority,
    this.estimatedHours,
  });

  @override
  List<Object?> get props => [childId, name, description, priority, estimatedHours];
}
