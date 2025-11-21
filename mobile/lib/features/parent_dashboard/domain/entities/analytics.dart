import 'package:equatable/equatable.dart';

class Analytics extends Equatable {
  final int totalSubjects;
  final int todoSubjects;
  final int doingSubjects;
  final int doneSubjects;
  final double completionRate;
  final List<WeeklyProgress> weeklyProgress;

  const Analytics({
    required this.totalSubjects,
    required this.todoSubjects,
    required this.doingSubjects,
    required this.doneSubjects,
    required this.completionRate,
    required this.weeklyProgress,
  });

  @override
  List<Object> get props => [
        totalSubjects,
        todoSubjects,
        doingSubjects,
        doneSubjects,
        completionRate,
        weeklyProgress,
      ];
}

class WeeklyProgress extends Equatable {
  final String date;
  final int count;

  const WeeklyProgress({
    required this.date,
    required this.count,
  });

  @override
  List<Object> get props => [date, count];
}
