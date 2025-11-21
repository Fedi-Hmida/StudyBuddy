import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/subject.dart';
import 'subject_model.g.dart';

@JsonSerializable()
class SubjectModel extends Subject {
  const SubjectModel({
    required super.id,
    required super.studentId,
    required super.name,
    super.description,
    required super.status,
    required super.priority,
    super.deadline,
    required super.estimatedHours,
    required super.actualHours,
    required super.notes,
    required super.createdBy,
    super.lastModifiedBy,
    required super.createdAt,
    required super.updatedAt,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectModelToJson(this);

  factory SubjectModel.fromEntity(Subject subject) {
    return SubjectModel(
      id: subject.id,
      studentId: subject.studentId,
      name: subject.name,
      description: subject.description,
      status: subject.status,
      priority: subject.priority,
      deadline: subject.deadline,
      estimatedHours: subject.estimatedHours,
      actualHours: subject.actualHours,
      notes: subject.notes,
      createdBy: subject.createdBy,
      lastModifiedBy: subject.lastModifiedBy,
      createdAt: subject.createdAt,
      updatedAt: subject.updatedAt,
    );
  }
}
