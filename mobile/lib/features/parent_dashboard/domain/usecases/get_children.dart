import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/child.dart';
import '../repositories/parent_repository.dart';

/// Use case for getting all children linked to a parent
/// No parameters required - uses parent's token for authentication
class GetChildren implements UseCase<List<Child>, NoParams> {
  final ParentRepository repository;

  GetChildren(this.repository);

  @override
  Future<Either<Failure, List<Child>>> call(NoParams params) async {
    return await repository.getChildren();
  }
}
