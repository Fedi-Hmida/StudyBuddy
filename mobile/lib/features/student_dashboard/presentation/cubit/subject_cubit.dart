import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../domain/usecases/add_subject.dart';
import '../../domain/usecases/get_subjects.dart';
import '../../domain/usecases/update_subject_notes.dart';
import '../../domain/usecases/update_subject_status.dart';
import 'subject_state.dart';

class SubjectCubit extends Cubit<SubjectState> {
  final GetSubjects getSubjectsUseCase;
  final AddSubject addSubjectUseCase;
  final UpdateSubjectStatus updateSubjectStatusUseCase;
  final UpdateSubjectNotes updateSubjectNotesUseCase;
  final FlutterSecureStorage secureStorage;

  SubjectCubit({
    required this.getSubjectsUseCase,
    required this.addSubjectUseCase,
    required this.updateSubjectStatusUseCase,
    required this.updateSubjectNotesUseCase,
    required this.secureStorage,
  }) : super(SubjectInitial());

  Future<void> loadSubjects() async {
    emit(SubjectLoading());
    
    try {
      final userId = await secureStorage.read(key: 'userId');
      if (userId == null) {
        emit(const SubjectError('User not logged in'));
        return;
      }

      final currentState = state;
      final status = currentState is SubjectsLoaded 
          ? currentState.currentFilter == 'all' 
              ? null 
              : currentState.currentFilter
          : null;

      final result = await getSubjectsUseCase(
        GetSubjectsParams(studentId: userId, status: status),
      );

      result.fold(
        (failure) => emit(SubjectError(failure.message)),
        (subjects) => emit(SubjectsLoaded(
          subjects: subjects,
          currentFilter: currentState is SubjectsLoaded 
              ? currentState.currentFilter 
              : 'all',
        )),
      );
    } catch (e) {
      emit(SubjectError('Failed to load subjects: $e'));
    }
  }

  void filterSubjects(String status) {
    final currentState = state;
    if (currentState is SubjectsLoaded) {
      emit(currentState.copyWith(currentFilter: status));
    }
  }

  Future<void> addSubject({
    required String name,
    String? description,
    required String priority,
    double? estimatedHours,
  }) async {
    final currentState = state;
    
    emit(SubjectLoading());

    final result = await addSubjectUseCase(
      AddSubjectParams(
        name: name,
        description: description,
        priority: priority,
        estimatedHours: estimatedHours,
      ),
    );

    result.fold(
      (failure) {
        emit(SubjectError(failure.message));
        if (currentState is SubjectsLoaded) {
          emit(currentState);
        }
      },
      (subject) async {
        emit(const SubjectOperationSuccess('Subject added successfully'));
        await loadSubjects();
      },
    );
  }

  Future<void> updateSubjectStatus(String subjectId, String status) async {
    final currentState = state;
    
    emit(SubjectLoading());

    final result = await updateSubjectStatusUseCase(
      UpdateSubjectStatusParams(subjectId: subjectId, status: status),
    );

    result.fold(
      (failure) {
        emit(SubjectError(failure.message));
        if (currentState is SubjectsLoaded) {
          emit(currentState);
        }
      },
      (subject) async {
        emit(const SubjectOperationSuccess('Status updated successfully'));
        await loadSubjects();
      },
    );
  }

  Future<void> updateSubjectNotes(String subjectId, String notes) async {
    final currentState = state;
    
    emit(SubjectLoading());

    final result = await updateSubjectNotesUseCase(
      UpdateSubjectNotesParams(subjectId: subjectId, notes: notes),
    );

    result.fold(
      (failure) {
        emit(SubjectError(failure.message));
        if (currentState is SubjectsLoaded) {
          emit(currentState);
        }
      },
      (subject) async {
        emit(const SubjectOperationSuccess('Notes updated successfully'));
        await loadSubjects();
      },
    );
  }

  Future<void> refreshSubjects() async {
    await loadSubjects();
  }
}
