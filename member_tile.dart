import 'package:flutter/material.dart';

class MemberTile extends StatelessWidget {
  final String name;

  const MemberTile({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(name),
      ),
    );
  }
}