import 'package:flutter/material.dart';
import '../../models/expense.model.dart';
import '../../data/fakeExpense.data.dart';
import './expenseCard.widget.dart';
class ExpenseList extends StatefulWidget {
  final List<Expense> expenses = fakeExpenses;

  ExpenseList({super.key});
  @override
  State<ExpenseList> createState() => _ExpenseListState();
}

class _ExpenseListState extends State<ExpenseList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.expenses.length,
      itemBuilder: (context, index) {
        final expense = widget.expenses[index];
        return Container(
          margin : EdgeInsets.symmetric(vertical: 6),
          child: ExpenseCard(expense: expense));
      },
    );
  }
}