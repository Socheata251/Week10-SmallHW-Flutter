import 'package:flutter/material.dart';

import 'ui/expense/expense_screen.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ExpensesScreen(),
  ));
}