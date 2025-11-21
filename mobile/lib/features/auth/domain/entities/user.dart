import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? grade;
  final String? parentId;
  final List<String>? children;
  final bool isVerified;
  final String? profilePicture;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.grade,
    this.parentId,
    this.children,
    required this.isVerified,
    this.profilePicture,
  });

  bool get isStudent => role == 'student';
  bool get isParent => role == 'parent';

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        role,
        grade,
        parentId,
        children,
        isVerified,
        profilePicture,
      ];
}
