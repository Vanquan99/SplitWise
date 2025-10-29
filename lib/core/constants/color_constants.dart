import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Gradient (Indigo to Purple)
  static const primaryGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF9333EA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Secondary Gradient (Purple to Pink)
  static const secondaryGradient = LinearGradient(
    colors: [Color(0xFF9333EA), Color(0xFFEC4899)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Light Background Gradient
  static const lightGradient = LinearGradient(
    colors: [Color(0xFFEDE9FE), Color(0xFFFCE7F3)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const headerGradient = LinearGradient(
    colors: [Color(0xFF3949AB), Color(0xFFD81B60)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const bgGroupGradient = LinearGradient(
    colors: [Color(0xFFFFF3E0), Color(0xFFFFEBEE)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Solid Colors
  static const primary = Color(0xFF6366F1); // Indigo
  static const secondary = Color(0xFF9333EA); // Purple
  static const accent = Color(0xFFEC4899); // Pink

  // Background
  static const background = Color(0xFFF8FAFC); // Light gray-blue
  static const cardBackground = Colors.white;

  // Income & Expense
  static const income = Color(0xFF10B981); // Green
  static const expense = Color(0xFFEF4444); // Red

  // Text
  static const textPrimary = Color(0xFF1E293B);
  static const textSecondary = Color(0xFF64748B);
  static const textHint = Color(0xFF94A3B8);

  // Others
  static const divider = Color(0xFFE2E8F0);
  static const shadow = Color(0x1A000000);
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFEF4444);

  // Border
  static const border = Color(0xFFFFCC80);
}
