import 'package:equatable/equatable.dart';

import '../../../student_dashboard/domain/entities/subject.dart';
import '../../domain/entities/analytics.dart';
import '../../domain/entities/child.dart';

/// Base class for all parent dashboard states
abstract class ParentState extends Equatable {
  const ParentState();

  @override
  List<Object?> get props => [];
}

/// Initial state when parent dashboard is first loaded
class ParentInitial extends ParentState {}

/// Loading state shown during API calls
class ParentLoading extends ParentState {}

/// State when children list is successfully loaded
class ChildrenLoaded extends ParentState {
  final List<Child> children;

  const ChildrenLoaded({required this.children});

  @override
  List<Object?> get props => [children];

  ChildrenLoaded copyWith({List<Child>? children}) {
    return ChildrenLoaded(
      children: children ?? this.children,
    );
  }
}

/// State when a child's subjects are successfully loaded
class ChildSubjectsLoaded extends ParentState {
  final String selectedChildId;
  final List<Subject> subjects;

  const ChildSubjectsLoaded({
    required this.selectedChildId,
    required this.subjects,
  });

  @override
  List<Object?> get props => [selectedChildId, subjects];

  ChildSubjectsLoaded copyWith({
    String? selectedChildId,
    List<Subject>? subjects,
  }) {
    return ChildSubjectsLoaded(
      selectedChildId: selectedChildId ?? this.selectedChildId,
      subjects: subjects ?? this.subjects,
    );
  }
}

/// State when child analytics are successfully loaded
class ChildAnalyticsLoaded extends ParentState {
  final Analytics analytics;
  final String childId;

  const ChildAnalyticsLoaded({
    required this.analytics,
    required this.childId,
  });

  @override
  List<Object?> get props => [analytics, childId];
}

/// State when an error occurs
class ParentError extends ParentState {
  final String message;

  const ParentError({required this.message});

  @override
  List<Object?> get props => [message];
}

/// State when an operation completes successfully
/// Used for operations like add/update/delete that don't return data
class ParentOperationSuccess extends ParentState {
  final String message;

  const ParentOperationSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

/// State specifically for link request generation
class LinkRequestGenerated extends ParentState {
  final String code;

  const LinkRequestGenerated({required this.code});

  @override
  List<Object?> get props => [code];
}
