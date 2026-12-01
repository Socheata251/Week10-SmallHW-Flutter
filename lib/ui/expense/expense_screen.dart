import 'package:flutter/material.dart';

import '../widgets/expense_card.dart';
import '../../model/expense.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Expense> _allExpenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: ExpenseType.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime.now(),
      category: ExpenseType.leisure,
    ),
    Expense(
      title: 'Salad',
      amount: 15.69,
      date: DateTime.now(),
      category: ExpenseType.food,
    ),
    Expense(
      title: 'Taxi',
      amount: 22.69,
      date: DateTime.now(),
      category: ExpenseType.travel,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[100],
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: const Text('Ronan-The-Best Expenses App'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.add)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: _allExpenses.length,
          itemBuilder: (context, index) =>
              ExpenseCard(expense: _allExpenses[index]),
        ),
      ),
    );
  }
}