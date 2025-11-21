import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'todo':
        return AppColors.todoRed;
      case 'doing':
        return AppColors.doingYellow;
      case 'done':
        return AppColors.doneGreen;
      default:
        return Colors.grey;
    }
  }

  String _getStatusLabel() {
    switch (status.toLowerCase()) {
      case 'todo':
        return 'To Do';
      case 'doing':
        return 'Doing';
      case 'done':
        return 'Done';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor();
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        _getStatusLabel(),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}
