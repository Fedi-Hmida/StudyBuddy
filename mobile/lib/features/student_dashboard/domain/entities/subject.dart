import 'package:equatable/equatable.dart';

class Subject extends Equatable {
  final String id;
  final String studentId;
  final String name;
  final String? description;
  final String status;
  final String priority;
  final DateTime? deadline;
  final double estimatedHours;
  final double actualHours;
  final String notes;
  final String createdBy;
  final String? lastModifiedBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Subject({
    required this.id,
    required this.studentId,
    required this.name,
    this.description,
    required this.status,
    required this.priority,
    this.deadline,
    required this.estimatedHours,
    required this.actualHours,
    required this.notes,
    required this.createdBy,
    this.lastModifiedBy,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isTodo => status == 'todo';
  bool get isDoing => status == 'doing';
  bool get isDone => status == 'done';

  @override
  List<Object?> get props => [
        id,
        studentId,
        name,
        description,
        status,
        priority,
        deadline,
        estimatedHours,
        actualHours,
        notes,
        createdBy,
        lastModifiedBy,
        createdAt,
        updatedAt,
      ];
}
