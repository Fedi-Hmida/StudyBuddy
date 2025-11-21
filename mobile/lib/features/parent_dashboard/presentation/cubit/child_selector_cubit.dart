import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

/// State for child selection in parent dashboard
/// Tracks which child is currently selected for viewing/managing
class ChildSelectorState extends Equatable {
  final String? selectedChildId;
  final String? selectedChildName;
  final String? selectedChildGrade;

  const ChildSelectorState({
    this.selectedChildId,
    this.selectedChildName,
    this.selectedChildGrade,
  });

  /// Check if a child is selected
  bool get hasSelection => selectedChildId != null;

  @override
  List<Object?> get props => [selectedChildId, selectedChildName, selectedChildGrade];

  ChildSelectorState copyWith({
    String? selectedChildId,
    String? selectedChildName,
    String? selectedChildGrade,
  }) {
    return ChildSelectorState(
      selectedChildId: selectedChildId ?? this.selectedChildId,
      selectedChildName: selectedChildName ?? this.selectedChildName,
      selectedChildGrade: selectedChildGrade ?? this.selectedChildGrade,
    );
  }
}

/// Cubit for managing child selection state
/// Simple state management for tracking which child the parent is viewing
class ChildSelectorCubit extends Cubit<ChildSelectorState> {
  ChildSelectorCubit() : super(const ChildSelectorState());

  /// Select a child by ID and name
  void selectChild(String childId, String childName, {String? grade}) {
    emit(ChildSelectorState(
      selectedChildId: childId,
      selectedChildName: childName,
      selectedChildGrade: grade,
    ));
  }

  /// Clear the current selection
  void clearSelection() {
    emit(const ChildSelectorState());
  }

  /// Check if a specific child is selected
  bool isSelected(String childId) {
    return state.selectedChildId == childId;
  }
}
