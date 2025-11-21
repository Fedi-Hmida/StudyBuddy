import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/child.dart';

part 'child_model.g.dart';

/// Data model for Child entity with JSON serialization
/// Extends the domain entity and adds serialization capabilities
@JsonSerializable()
class ChildModel extends Child {
  const ChildModel({
    required super.id,
    required super.name,
    required super.email,
    super.grade,
    super.profilePicture,
    super.subjectCount,
    super.completionRate,
  });

  /// Create ChildModel from JSON
  factory ChildModel.fromJson(Map<String, dynamic> json) =>
      _$ChildModelFromJson(json);

  /// Convert ChildModel to JSON
  Map<String, dynamic> toJson() => _$ChildModelToJson(this);

  /// Create ChildModel from Child entity
  factory ChildModel.fromEntity(Child child) {
    return ChildModel(
      id: child.id,
      name: child.name,
      email: child.email,
      grade: child.grade,
      profilePicture: child.profilePicture,
      subjectCount: child.subjectCount,
      completionRate: child.completionRate,
    );
  }
}
