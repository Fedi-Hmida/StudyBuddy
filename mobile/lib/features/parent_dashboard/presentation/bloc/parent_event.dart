import 'package:equatable/equatable.dart';

/// Base class for all parent dashboard events
abstract class ParentEvent extends Equatable {
  const ParentEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load all children linked to the parent
class LoadChildren extends ParentEvent {}

/// Event to select a child and load their subjects
class SelectChild extends ParentEvent {
  final String childId;

  const SelectChild({required this.childId});

  @override
  List<Object?> get props => [childId];
}

/// Event to load subjects for a specific child
class LoadChildSubjects extends ParentEvent {
  final String childId;

  const LoadChildSubjects({required this.childId});

  @override
  List<Object?> get props => [childId];
}

/// Event to load analytics for a specific child
class LoadChildAnalytics extends ParentEvent {
  final String childId;

  const LoadChildAnalytics({required this.childId});

  @override
  List<Object?> get props => [childId];
}

/// Event to create a new subject for a child
class CreateSubjectForChild extends ParentEvent {
  final String childId;
  final String name;
  final String? description;
  final String priority;
  final double? estimatedHours;

  const CreateSubjectForChild({
    required this.childId,
    required this.name,
    this.description,
    required this.priority,
    this.estimatedHours,
  });

  @override
  List<Object?> get props => [childId, name, description, priority, estimatedHours];
}

/// Event to update an existing subject (full CRUD for parents)
class UpdateSubject extends ParentEvent {
  final String subjectId;
  final String? name;
  final String? description;
  final String? status;
  final String? priority;
  final DateTime? deadline;
  final double? estimatedHours;
  final double? actualHours;

  const UpdateSubject({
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

/// Event to delete a subject (parent-only permission)
class DeleteSubject extends ParentEvent {
  final String subjectId;

  const DeleteSubject({required this.subjectId});

  @override
  List<Object?> get props => [subjectId];
}

/// Event to generate a link request code
class GenerateLinkRequest extends ParentEvent {}

/// Event to approve a child's link request using a code
class ApproveLinkRequest extends ParentEvent {
  final String code;

  const ApproveLinkRequest({required this.code});

  @override
  List<Object?> get props => [code];
}

/// Event to refresh children list
class RefreshChildren extends ParentEvent {}

/// Event to refresh subjects for current child
class RefreshChildSubjects extends ParentEvent {
  final String childId;

  const RefreshChildSubjects({required this.childId});

  @override
  List<Object?> get props => [childId];
}
