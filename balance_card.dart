import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  final String text;

  const BalanceCard({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(
          Icons.money_off,
          color: Colors.red,
        ),
        title: Text(text),
      ),
    );
  }
}