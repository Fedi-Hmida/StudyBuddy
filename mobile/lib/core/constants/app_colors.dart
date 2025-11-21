import 'package:flutter/material.dart';

class AppColors {
  // Status Colors
  static const Color todoRed = Color(0xFFE74C3C);
  static const Color doingYellow = Color(0xFFF39C12);
  static const Color doneGreen = Color(0xFF27AE60);
  
  // Role-specific themes
  static const Color studentPrimary = Color(0xFF3498DB);
  static const Color studentPrimaryDark = Color(0xFF2980B9);
  static const Color parentPrimary = Color(0xFF9B59B6);
  static const Color parentPrimaryDark = Color(0xFF8E44AD);
  
  // Neutral Colors
  static const Color background = Color(0xFFF5F7FA);
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF2C3E50);
  static const Color textSecondary = Color(0xFF7F8C8D);
  static const Color border = Color(0xFFE0E0E0);
  static const Color error = Color(0xFFE74C3C);
  static const Color success = Color(0xFF27AE60);
  static const Color warning = Color(0xFFF39C12);
  static const Color info = Color(0xFF3498DB);

  // Priority Colors
  static const Color priorityLow = Color(0xFF95A5A6);
  static const Color priorityMedium = Color(0xFFF39C12);
  static const Color priorityHigh = Color(0xFFE74C3C);

  // Get status color by status string
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'todo':
        return todoRed;
      case 'doing':
        return doingYellow;
      case 'done':
        return doneGreen;
      default:
        return textSecondary;
    }
  }

  // Get priority color by priority string
  static Color getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'low':
        return priorityLow;
      case 'medium':
        return priorityMedium;
      case 'high':
        return priorityHigh;
      default:
        return textSecondary;
    }
  }
}
