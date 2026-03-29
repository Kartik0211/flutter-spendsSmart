import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:spendsmart/constants.dart';
import 'package:spendsmart/models/transaction_model.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const TransactionTile({
    super.key,
    required this.transaction,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == 'income';
    final amountColor = isIncome ? AppColors.successGreen : AppColors.accentOrange;
    final prefix = isIncome ? '+' : '-';
    
    // Formatting currency and date
    final amountFormatted = NumberFormat.currency(symbol: '\$').format(transaction.amount);
    final dateFormatted = DateFormat('MMM dd, yyyy').format(transaction.date);

    return ListTile(
      onTap: onTap,
      onLongPress: onLongPress,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          _getCategoryIcon(transaction.category),
          color: AppColors.primaryPurple,
        ),
      ),
      title: Text(
        transaction.category,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: AppColors.darkNavy,
        ),
      ),
      subtitle: Text(
        dateFormatted,
        style: const TextStyle(
          color: AppColors.textLight,
          fontSize: 12,
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '$prefix$amountFormatted',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: amountColor,
            ),
          ),
          if (transaction.note.isNotEmpty)
            const SizedBox(height: 4),
          if (transaction.note.isNotEmpty)
            Text(
              transaction.note,
              style: const TextStyle(
                color: AppColors.textLight,
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.fastfood_rounded;
      case 'transport':
        return Icons.directions_car_rounded;
      case 'shopping':
        return Icons.shopping_bag_rounded;
      case 'salary':
        return Icons.attach_money_rounded;
      case 'health':
        return Icons.medical_services_rounded;
      default:
        return Icons.category_rounded;
    }
  }
}
