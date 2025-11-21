import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/analytics.dart';

part 'analytics_model.g.dart';

/// Data model for Analytics entity with JSON serialization
@JsonSerializable()
class AnalyticsModel extends Analytics {
  const AnalyticsModel({
    required super.totalSubjects,
    required super.todoSubjects,
    required super.doingSubjects,
    required super.doneSubjects,
    required super.completionRate,
    required List<WeeklyProgressModel> super.weeklyProgress,
  });

  /// Create AnalyticsModel from JSON
  factory AnalyticsModel.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsModelFromJson(json);

  /// Convert AnalyticsModel to JSON
  Map<String, dynamic> toJson() => _$AnalyticsModelToJson(this);

  /// Create AnalyticsModel from Analytics entity
  factory AnalyticsModel.fromEntity(Analytics analytics) {
    return AnalyticsModel(
      totalSubjects: analytics.totalSubjects,
      todoSubjects: analytics.todoSubjects,
      doingSubjects: analytics.doingSubjects,
      doneSubjects: analytics.doneSubjects,
      completionRate: analytics.completionRate,
      weeklyProgress: analytics.weeklyProgress
          .map((wp) => WeeklyProgressModel.fromEntity(wp))
          .toList(),
    );
  }
}

/// Data model for WeeklyProgress with JSON serialization
@JsonSerializable()
class WeeklyProgressModel extends WeeklyProgress {
  const WeeklyProgressModel({
    required super.date,
    required super.count,
  });

  /// Create WeeklyProgressModel from JSON
  factory WeeklyProgressModel.fromJson(Map<String, dynamic> json) =>
      _$WeeklyProgressModelFromJson(json);

  /// Convert WeeklyProgressModel to JSON
  Map<String, dynamic> toJson() => _$WeeklyProgressModelToJson(this);

  /// Create WeeklyProgressModel from WeeklyProgress entity
  factory WeeklyProgressModel.fromEntity(WeeklyProgress progress) {
    return WeeklyProgressModel(
      date: progress.date,
      count: progress.count,
    );
  }
}
