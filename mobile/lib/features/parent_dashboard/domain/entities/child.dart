import 'package:equatable/equatable.dart';

class Child extends Equatable {
  final String id;
  final String name;
  final String email;
  final int? grade;
  final String? profilePicture;
  final int subjectCount;
  final double completionRate;

  const Child({
    required this.id,
    required this.name,
    required this.email,
    this.grade,
    this.profilePicture,
    this.subjectCount = 0,
    this.completionRate = 0.0,
  });

  @override
  List<Object?> get props => [id, name, email, grade, profilePicture, subjectCount, completionRate];
}
