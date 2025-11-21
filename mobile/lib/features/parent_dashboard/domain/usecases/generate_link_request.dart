import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/parent_repository.dart';

/// Use case for generating a link request code for child linking
/// Returns the generated code that can be shared with the child
class GenerateLinkRequest implements UseCase<String, NoParams> {
  final ParentRepository repository;

  GenerateLinkRequest(this.repository);

  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    return await repository.generateLinkRequest();
  }
}
