import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../model/expense.dart';

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key, required this.expense});

  final Expense expense;
  IconData get _icon {
    switch (expense.category) {
      case ExpenseType.food:
        return Icons.lunch_dining;
      case ExpenseType.travel:
        return Icons.flight_takeoff;
      case ExpenseType.leisure:
        return Icons.movie;
      case ExpenseType.work:
        return Icons.work;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(_icon),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(expense.title, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 4),
                  // Date formatted with intl
                  Text(DateFormat.yMd().format(expense.date)),
                ],
              ),
            ),
            // Price in dollars
            Text(
              '${expense.amount.toStringAsFixed(2)} \$',
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}