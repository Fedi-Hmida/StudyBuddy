import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/add_subject_for_child.dart';
import '../../domain/usecases/approve_link_request.dart';
import '../../domain/usecases/delete_subject.dart';
import '../../domain/usecases/generate_link_request.dart';
import '../../domain/usecases/get_child_analytics.dart';
import '../../domain/usecases/get_child_subjects.dart';
import '../../domain/usecases/get_children.dart';
import '../../domain/usecases/update_subject.dart';
import 'parent_event.dart';
import 'parent_state.dart';

/// BLoC for managing parent dashboard state and operations
/// Handles all parent-specific operations including child management,
/// subject CRUD operations, analytics, and link requests
class ParentBloc extends Bloc<ParentEvent, ParentState> {
  final GetChildren getChildren;
  final GetChildSubjects getChildSubjects;
  final AddSubjectForChild addSubjectForChild;
  final UpdateSubject updateSubject;
  final DeleteSubject deleteSubject;
  final GetChildAnalytics getChildAnalytics;
  final GenerateLinkRequest generateLinkRequest;
  final ApproveLinkRequest approveLinkRequest;

  ParentBloc({
    required this.getChildren,
    required this.getChildSubjects,
    required this.addSubjectForChild,
    required this.updateSubject,
    required this.deleteSubject,
    required this.getChildAnalytics,
    required this.generateLinkRequest,
    required this.approveLinkRequest,
  }) : super(ParentInitial()) {
    on<LoadChildren>(_onLoadChildren);
    on<SelectChild>(_onSelectChild);
    on<LoadChildSubjects>(_onLoadChildSubjects);
    on<LoadChildAnalytics>(_onLoadChildAnalytics);
    on<CreateSubjectForChild>(_onCreateSubjectForChild);
    on<UpdateSubject>(_onUpdateSubject);
    on<DeleteSubject>(_onDeleteSubject);
    on<GenerateLinkRequest>(_onGenerateLinkRequest);
    on<ApproveLinkRequest>(_onApproveLinkRequest);
    on<RefreshChildren>(_onRefreshChildren);
    on<RefreshChildSubjects>(_onRefreshChildSubjects);
  }

  /// Load all children linked to the parent
  Future<void> _onLoadChildren(
    LoadChildren event,
    Emitter<ParentState> emit,
  ) async {
    emit(ParentLoading());

    final result = await getChildren(NoParams());

    result.fold(
      (failure) => emit(ParentError(message: failure.message)),
      (children) => emit(ChildrenLoaded(children: children)),
    );
  }

  /// Select a child and load their subjects
  Future<void> _onSelectChild(
    SelectChild event,
    Emitter<ParentState> emit,
  ) async {
    emit(ParentLoading());

    final result = await getChildSubjects(
      GetChildSubjectsParams(childId: event.childId),
    );

    result.fold(
      (failure) => emit(ParentError(message: failure.message)),
      (subjects) => emit(ChildSubjectsLoaded(
        selectedChildId: event.childId,
        subjects: subjects,
      )),
    );
  }

  /// Load subjects for a specific child
  Future<void> _onLoadChildSubjects(
    LoadChildSubjects event,
    Emitter<ParentState> emit,
  ) async {
    emit(ParentLoading());

    final result = await getChildSubjects(
      GetChildSubjectsParams(childId: event.childId),
    );

    result.fold(
      (failure) => emit(ParentError(message: failure.message)),
      (subjects) => emit(ChildSubjectsLoaded(
        selectedChildId: event.childId,
        subjects: subjects,
      )),
    );
  }

  /// Load analytics for a specific child
  Future<void> _onLoadChildAnalytics(
    LoadChildAnalytics event,
    Emitter<ParentState> emit,
  ) async {
    emit(ParentLoading());

    final result = await getChildAnalytics(
      GetChildAnalyticsParams(childId: event.childId),
    );

    result.fold(
      (failure) => emit(ParentError(message: failure.message)),
      (analytics) => emit(ChildAnalyticsLoaded(
        analytics: analytics,
        childId: event.childId,
      )),
    );
  }

  /// Create a new subject for a child
  Future<void> _onCreateSubjectForChild(
    CreateSubjectForChild event,
    Emitter<ParentState> emit,
  ) async {
    emit(ParentLoading());

    final result = await addSubjectForChild(
      AddSubjectForChildParams(
        childId: event.childId,
        name: event.name,
        description: event.description,
        priority: event.priority,
        estimatedHours: event.estimatedHours,
      ),
    );

    result.fold(
      (failure) => emit(ParentError(message: failure.message)),
      (_) async {
        emit(const ParentOperationSuccess(message: 'Subject created successfully'));
        
        // Reload subjects after creation
        final subjectsResult = await getChildSubjects(
          GetChildSubjectsParams(childId: event.childId),
        );
        
        subjectsResult.fold(
          (failure) => emit(ParentError(message: failure.message)),
          (subjects) => emit(ChildSubjectsLoaded(
            selectedChildId: event.childId,
            subjects: subjects,
          )),
        );
      },
    );
  }

  /// Update an existing subject
  Future<void> _onUpdateSubject(
    UpdateSubject event,
    Emitter<ParentState> emit,
  ) async {
    // Get current child ID from state
    String? childId;
    if (state is ChildSubjectsLoaded) {
      childId = (state as ChildSubjectsLoaded).selectedChildId;
    }

    emit(ParentLoading());

    final result = await updateSubject(
      UpdateSubjectParams(
        subjectId: event.subjectId,
        name: event.name,
        description: event.description,
        status: event.status,
        priority: event.priority,
        deadline: event.deadline,
        estimatedHours: event.estimatedHours,
        actualHours: event.actualHours,
      ),
    );

    result.fold(
      (failure) => emit(ParentError(message: failure.message)),
      (_) async {
        emit(const ParentOperationSuccess(message: 'Subject updated successfully'));
        
        // Reload subjects if we have a child ID
        if (childId != null) {
          final subjectsResult = await getChildSubjects(
            GetChildSubjectsParams(childId: childId),
          );
          
          subjectsResult.fold(
            (failure) => emit(ParentError(message: failure.message)),
            (subjects) => emit(ChildSubjectsLoaded(
              selectedChildId: childId!,
              subjects: subjects,
            )),
          );
        }
      },
    );
  }

  /// Delete a subject
  Future<void> _onDeleteSubject(
    DeleteSubject event,
    Emitter<ParentState> emit,
  ) async {
    // Get current child ID from state
    String? childId;
    if (state is ChildSubjectsLoaded) {
      childId = (state as ChildSubjectsLoaded).selectedChildId;
    }

    emit(ParentLoading());

    final result = await deleteSubject(
      DeleteSubjectParams(subjectId: event.subjectId),
    );

    result.fold(
      (failure) => emit(ParentError(message: failure.message)),
      (_) async {
        emit(const ParentOperationSuccess(message: 'Subject deleted successfully'));
        
        // Reload subjects if we have a child ID
        if (childId != null) {
          final subjectsResult = await getChildSubjects(
            GetChildSubjectsParams(childId: childId),
          );
          
          subjectsResult.fold(
            (failure) => emit(ParentError(message: failure.message)),
            (subjects) => emit(ChildSubjectsLoaded(
              selectedChildId: childId!,
              subjects: subjects,
            )),
          );
        }
      },
    );
  }

  /// Generate a link request code
  Future<void> _onGenerateLinkRequest(
    GenerateLinkRequest event,
    Emitter<ParentState> emit,
  ) async {
    emit(ParentLoading());

    final result = await generateLinkRequest(NoParams());

    result.fold(
      (failure) => emit(ParentError(message: failure.message)),
      (code) => emit(LinkRequestGenerated(code: code)),
    );
  }

  /// Approve a child's link request
  Future<void> _onApproveLinkRequest(
    ApproveLinkRequest event,
    Emitter<ParentState> emit,
  ) async {
    emit(ParentLoading());

    final result = await approveLinkRequest(
      ApproveLinkRequestParams(code: event.code),
    );

    result.fold(
      (failure) => emit(ParentError(message: failure.message)),
      (_) async {
        emit(const ParentOperationSuccess(message: 'Child linked successfully'));
        
        // Reload children list
        final childrenResult = await getChildren(NoParams());
        
        childrenResult.fold(
          (failure) => emit(ParentError(message: failure.message)),
          (children) => emit(ChildrenLoaded(children: children)),
        );
      },
    );
  }

  /// Refresh children list
  Future<void> _onRefreshChildren(
    RefreshChildren event,
    Emitter<ParentState> emit,
  ) async {
    add(LoadChildren());
  }

  /// Refresh child subjects
  Future<void> _onRefreshChildSubjects(
    RefreshChildSubjects event,
    Emitter<ParentState> emit,
  ) async {
    add(LoadChildSubjects(childId: event.childId));
  }
}
