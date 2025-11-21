import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/subject.dart';
import '../repositories/subject_repository.dart';

class AddSubject implements UseCase<Subject, AddSubjectParams> {
  final SubjectRepository repository;

  AddSubject(this.repository);

  @override
  Future<Either<Failure, Subject>> call(AddSubjectParams params) async {
    return await repository.addSubject(
      name: params.name,
      description: params.description,
      priority: params.priority,
      estimatedHours: params.estimatedHours,
    );
  }
}

class AddSubjectParams extends Equatable {
  final String name;
  final String? description;
  final String priority;
  final double? estimatedHours;

  const AddSubjectParams({
    required this.name,
    this.description,
    required this.priority,
    this.estimatedHours,
  });

  @override
  List<Object?> get props => [name, description, priority, estimatedHours];
}
