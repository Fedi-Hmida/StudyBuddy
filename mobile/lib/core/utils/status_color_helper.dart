import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class StatusColorHelper {
  static Color getStatusColor(String status) {
    return AppColors.getStatusColor(status);
  }

  static String getStatusLabel(String status) {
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

  static IconData getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'todo':
        return Icons.circle_outlined;
      case 'doing':
        return Icons.pending_outlined;
      case 'done':
        return Icons.check_circle_outline;
      default:
        return Icons.circle_outlined;
    }
  }

  static Color getPriorityColor(String priority) {
    return AppColors.getPriorityColor(priority);
  }

  static String getPriorityLabel(String priority) {
    switch (priority.toLowerCase()) {
      case 'low':
        return 'Low';
      case 'medium':
        return 'Medium';
      case 'high':
        return 'High';
      default:
        return priority;
    }
  }
}
