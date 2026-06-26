import 'package:flutter/material.dart';

class ExpenseCard extends StatelessWidget {
  final String title;
  final String paidBy;
  final String amount;

  const ExpenseCard({
    super.key,
    required this.title,
    required this.paidBy,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(
          Icons.receipt_long,
          color: Colors.orange,
        ),
        title: Text(title),
        subtitle: Text("Paid by $paidBy"),
        trailing: Text(
          amount,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
      ),
    );
  }
}