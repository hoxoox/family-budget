import 'package:flutter/material.dart';
import 'transaction_model.dart';

class CategoryModel {
  final String name;
  final String nameAr;
  final IconData icon;
  final Color color;
  final TransactionType type;

  const CategoryModel({
    required this.name,
    required this.nameAr,
    required this.icon,
    required this.color,
    required this.type,
  });
}

class AppCategories {
  static const List<CategoryModel> billCategories = [
    CategoryModel(
      name: 'Groceries',
      nameAr: 'بقالة',
      icon: Icons.shopping_cart,
      color: Color(0xFF9C27B0),
      type: TransactionType.bill,
    ),
    CategoryModel(
      name: 'Electricity',
      nameAr: 'كهرباء',
      icon: Icons.electric_bolt,
      color: Color(0xFFFF9800),
      type: TransactionType.bill,
    ),
    CategoryModel(
      name: 'Rent',
      nameAr: 'إيجار',
      icon: Icons.home,
      color: Color(0xFF2196F3),
      type: TransactionType.bill,
    ),
    CategoryModel(
      name: 'Water',
      nameAr: 'مياه',
      icon: Icons.water_drop,
      color: Color(0xFF00BCD4),
      type: TransactionType.bill,
    ),
    CategoryModel(
      name: 'Internet',
      nameAr: 'إنترنت',
      icon: Icons.wifi,
      color: Color(0xFF4CAF50),
      type: TransactionType.bill,
    ),
  ];

  static const List<CategoryModel> expenseCategories = [
    CategoryModel(
      name: 'Groceries',
      nameAr: 'بقالة',
      icon: Icons.shopping_basket,
      color: Color(0xFF9C27B0),
      type: TransactionType.expense,
    ),
    CategoryModel(
      name: 'Dining',
      nameAr: 'مطاعم',
      icon: Icons.restaurant,
      color: Color(0xFFE91E63),
      type: TransactionType.expense,
    ),
    CategoryModel(
      name: 'Transport',
      nameAr: 'نقل',
      icon: Icons.directions_car,
      color: Color(0xFF3F51B5),
      type: TransactionType.expense,
    ),
    CategoryModel(
      name: 'Utilities',
      nameAr: 'مرافق',
      icon: Icons.build,
      color: Color(0xFF607D8B),
      type: TransactionType.expense,
    ),
    CategoryModel(
      name: 'Personal',
      nameAr: 'شخصي',
      icon: Icons.person,
      color: Color(0xFFFF5722),
      type: TransactionType.expense,
    ),
  ];

  static const List<CategoryModel> savingsCategories = [
    CategoryModel(
      name: 'Emergency Fund',
      nameAr: 'صندوق الطوارئ',
      icon: Icons.health_and_safety,
      color: Color(0xFF4CAF50),
      type: TransactionType.savings,
    ),
    CategoryModel(
      name: 'Laptop',
      nameAr: 'لاب توب',
      icon: Icons.laptop,
      color: Color(0xFF2196F3),
      type: TransactionType.savings,
    ),
    CategoryModel(
      name: 'Vacation',
      nameAr: 'إجازة',
      icon: Icons.beach_access,
      color: Color(0xFFFF9800),
      type: TransactionType.savings,
    ),
  ];

  static const List<CategoryModel> debtCategories = [
    CategoryModel(
      name: 'Car Loan',
      nameAr: 'سيارة',
      icon: Icons.directions_car,
      color: Color(0xFFF44336),
      type: TransactionType.debt,
    ),
    CategoryModel(
      name: 'Student Debt',
      nameAr: 'ديون طلابية',
      icon: Icons.school,
      color: Color(0xFF9C27B0),
      type: TransactionType.debt,
    ),
  ];

  static const List<CategoryModel> incomeCategories = [
    CategoryModel(
      name: 'Salary',
      nameAr: 'راتب',
      icon: Icons.attach_money,
      color: Color(0xFF4CAF50),
      type: TransactionType.income,
    ),
    CategoryModel(
      name: 'Freelance',
      nameAr: 'عمل حر',
      icon: Icons.work,
      color: Color(0xFF2196F3),
      type: TransactionType.income,
    ),
    CategoryModel(
      name: 'Investment',
      nameAr: 'استثمار',
      icon: Icons.trending_up,
      color: Color(0xFFFF9800),
      type: TransactionType.income,
    ),
  ];

  static List<CategoryModel> getByType(TransactionType type) {
    switch (type) {
      case TransactionType.income:
        return incomeCategories;
      case TransactionType.bill:
        return billCategories;
      case TransactionType.expense:
        return expenseCategories;
      case TransactionType.savings:
        return savingsCategories;
      case TransactionType.debt:
        return debtCategories;
    }
  }
}
