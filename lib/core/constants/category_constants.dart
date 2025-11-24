import 'package:flutter/material.dart';
import 'color_constants.dart';

class ExpenseCategory {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  const ExpenseCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

class AppCategories {
  AppCategories._();

  // Expense Categories
  static final List<ExpenseCategory> expenseCategories = [
    const ExpenseCategory(
      id: 'food',
      name: 'Ăn uống',
      icon: Icons.restaurant,
      color: Colors.orange,
    ),
    const ExpenseCategory(
      id: 'shopping',
      name: 'Mua sắm',
      icon: Icons.shopping_bag,
      color: Colors.pink,
    ),
    const ExpenseCategory(
      id: 'transport',
      name: 'Di chuyển',
      icon: Icons.directions_car,
      color: Colors.blue,
    ),
    const ExpenseCategory(
      id: 'entertainment',
      name: 'Giải trí',
      icon: Icons.movie,
      color: Colors.purple,
    ),
    const ExpenseCategory(
      id: 'health',
      name: 'Sức khỏe',
      icon: Icons.medical_services,
      color: Colors.red,
    ),
    const ExpenseCategory(
      id: 'education',
      name: 'Học tập',
      icon: Icons.school,
      color: Colors.indigo,
    ),
    const ExpenseCategory(
      id: 'bills',
      name: 'Hóa đơn',
      icon: Icons.receipt_long,
      color: Colors.teal,
    ),
    const ExpenseCategory(
      id: 'other',
      name: 'Khác',
      icon: Icons.more_horiz,
      color: Colors.grey,
    ),
  ];

  // Income Categories
  static final List<ExpenseCategory> incomeCategories = [
    const ExpenseCategory(
      id: 'salary',
      name: 'Lương',
      icon: Icons.account_balance_wallet,
      color: AppColors.income,
    ),
    const ExpenseCategory(
      id: 'bonus',
      name: 'Thưởng',
      icon: Icons.card_giftcard,
      color: Colors.amber,
    ),
    const ExpenseCategory(
      id: 'investment',
      name: 'Đầu tư',
      icon: Icons.trending_up,
      color: Colors.green,
    ),
    const ExpenseCategory(
      id: 'other_income',
      name: 'Khác',
      icon: Icons.attach_money,
      color: Colors.lightGreen,
    ),
  ];

  static ExpenseCategory? getCategoryById(String id, bool isExpense) {
    final categories = isExpense ? expenseCategories : incomeCategories;
    try {
      return categories.firstWhere((cat) => cat.id == id);
    } catch (_) {
      return null;
    }
  }

  static String getCategoryName(String id, bool isExpense) {
    final category = getCategoryById(id, isExpense);
    return category?.name ?? 'Không rõ';
  }

  static IconData getCategoryIcon(String id, bool isExpense) {
    final category = getCategoryById(id, isExpense);
    return category?.icon ?? Icons.help_outline;
  }

  static Color getCategoryColor(String id, bool isExpense) {
    final category = getCategoryById(id, isExpense);
    return category?.color ?? Colors.grey;
  }
}
