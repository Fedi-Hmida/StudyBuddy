import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/parent_repository.dart';

/// Use case for approving a child's link request using the provided code
class ApproveLinkRequest implements UseCase<void, ApproveLinkRequestParams> {
  final ParentRepository repository;

  ApproveLinkRequest(this.repository);

  @override
  Future<Either<Failure, void>> call(ApproveLinkRequestParams params) async {
    return await repository.approveLinkRequest(params.code);
  }
}

/// Parameters for ApproveLinkRequest use case
class ApproveLinkRequestParams extends Equatable {
  final String code;

  const ApproveLinkRequestParams({required this.code});

  @override
  List<Object?> get props => [code];
}
