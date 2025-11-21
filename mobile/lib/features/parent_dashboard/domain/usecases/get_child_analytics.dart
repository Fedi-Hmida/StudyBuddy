import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/analytics.dart';
import '../repositories/parent_repository.dart';

/// Use case for getting analytics data for a specific child
class GetChildAnalytics implements UseCase<Analytics, GetChildAnalyticsParams> {
  final ParentRepository repository;

  GetChildAnalytics(this.repository);

  @override
  Future<Either<Failure, Analytics>> call(GetChildAnalyticsParams params) async {
    return await repository.getChildAnalytics(params.childId);
  }
}

/// Parameters for GetChildAnalytics use case
class GetChildAnalyticsParams extends Equatable {
  final String childId;

  const GetChildAnalyticsParams({required this.childId});

  @override
  List<Object?> get props => [childId];
}
