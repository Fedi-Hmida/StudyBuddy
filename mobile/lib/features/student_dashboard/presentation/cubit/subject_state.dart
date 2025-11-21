import 'package:equatable/equatable.dart';

import '../../domain/entities/subject.dart';

abstract class SubjectState extends Equatable {
  const SubjectState();

  @override
  List<Object?> get props => [];
}

class SubjectInitial extends SubjectState {}

class SubjectLoading extends SubjectState {}

class SubjectsLoaded extends SubjectState {
  final List<Subject> subjects;
  final String currentFilter;

  const SubjectsLoaded({
    required this.subjects,
    this.currentFilter = 'all',
  });

  SubjectsLoaded copyWith({
    List<Subject>? subjects,
    String? currentFilter,
  }) {
    return SubjectsLoaded(
      subjects: subjects ?? this.subjects,
      currentFilter: currentFilter ?? this.currentFilter,
    );
  }

  List<Subject> get filteredSubjects {
    if (currentFilter == 'all') return subjects;
    return subjects.where((s) => s.status == currentFilter).toList();
  }

  int get todoCount => subjects.where((s) => s.isTodo).length;
  int get doingCount => subjects.where((s) => s.isDoing).length;
  int get doneCount => subjects.where((s) => s.isDone).length;
  double get completionRate => subjects.isEmpty
      ? 0
      : (doneCount / subjects.length * 100).roundToDouble();

  @override
  List<Object?> get props => [subjects, currentFilter];
}

class SubjectError extends SubjectState {
  final String message;

  const SubjectError(this.message);

  @override
  List<Object> get props => [message];
}

class SubjectOperationSuccess extends SubjectState {
  final String message;

  const SubjectOperationSuccess(this.message);

  @override
  List<Object> get props => [message];
}
