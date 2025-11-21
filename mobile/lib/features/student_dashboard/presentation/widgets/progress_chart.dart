import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class ProgressChart extends StatelessWidget {
  final int todoCount;
  final int doingCount;
  final int doneCount;

  const ProgressChart({
    super.key,
    required this.todoCount,
    required this.doingCount,
    required this.doneCount,
  });

  @override
  Widget build(BuildContext context) {
    final total = todoCount + doingCount + doneCount;
    
    if (total == 0) {
      return const Center(
        child: Text(
          'No subjects yet',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return PieChart(
      PieChartData(
        sections: [
          if (todoCount > 0)
            PieChartSectionData(
              value: todoCount.toDouble(),
              color: AppColors.todoRed,
              title: '$todoCount\nTo Do',
              radius: 50,
              titleStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          if (doingCount > 0)
            PieChartSectionData(
              value: doingCount.toDouble(),
              color: AppColors.doingYellow,
              title: '$doingCount\nDoing',
              radius: 50,
              titleStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          if (doneCount > 0)
            PieChartSectionData(
              value: doneCount.toDouble(),
              color: AppColors.doneGreen,
              title: '$doneCount\nDone',
              radius: 50,
              titleStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
        ],
        sectionsSpace: 2,
        centerSpaceRadius: 40,
      ),
    );
  }
}
