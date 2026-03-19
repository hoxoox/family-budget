import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/transaction_model.dart';
import '../../../providers/budget_provider.dart';
import '../../../theme/app_colors.dart';

class CategoryTable extends StatelessWidget {
  final String titleAr;
  final String titleEn;
  final TransactionType type;
  final Color accentColor;

  const CategoryTable({
    super.key,
    required this.titleAr,
    required this.titleEn,
    required this.type,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BudgetProvider>();
    final items = provider.getByType(type);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 16,
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          titleAr,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          titleEn,
                          style: const TextStyle(
                            fontSize: 9,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Icon(Icons.add_circle_outline, color: accentColor, size: 22),
              ],
            ),
          ),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'لا توجد بيانات',
                style: TextStyle(color: AppColors.textLight, fontSize: 12),
              ),
            )
          else
            ...items.map((item) => _TransactionRow(item: item)),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  final TransactionModel item;

  const _TransactionRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.category,
                  style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
                ),
                Text(
                  item.categoryAr,
                  style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${item.plannedAmount.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
                const Text(
                  'مخطط',
                  style: TextStyle(fontSize: 8, color: AppColors.textLight),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${item.actualAmount.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: item.actualAmount > item.plannedAmount
                        ? AppColors.expenses
                        : AppColors.income,
                  ),
                ),
                const Text(
                  'فعلي',
                  style: TextStyle(fontSize: 8, color: AppColors.textLight),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
