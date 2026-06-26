import 'package:flutter/material.dart';

class GroupCard extends StatelessWidget {
  final String groupName;
  final String members;
  final String amount;

  const GroupCard({
    super.key,
    required this.groupName,
    required this.members,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.group),
        ),
        title: Text(groupName),
        subtitle: Text(members),
        trailing: Text(
          amount,
          style: const TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}