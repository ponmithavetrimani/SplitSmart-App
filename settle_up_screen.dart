import 'package:flutter/material.dart';

class SettleUpScreen extends StatelessWidget {
  const SettleUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settle Up"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Card(
              elevation: 3,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.red,
                  child: Icon(
                    Icons.payment,
                    color: Colors.white,
                  ),
                ),

                title: const Text("Rahul owes Arjun"),
                subtitle: const Text("Pending Payment"),

                trailing: const Text(
                  "₹300",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              elevation: 3,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.red,
                  child: Icon(
                    Icons.payment,
                    color: Colors.white,
                  ),
                ),

                title: const Text("Bala owes Arjun"),
                subtitle: const Text("Pending Payment"),

                trailing: const Text(
                  "₹500",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                onPressed: () {
                  // UPI functionality will be added later
                },

                icon: const Icon(Icons.account_balance_wallet),

                label: const Text(
                  "Pay via UPI",
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,

              child: OutlinedButton.icon(
                onPressed: () {
                  // Settlement confirmation later
                },

                icon: const Icon(Icons.check_circle),

                label: const Text(
                  "Mark as Settled",
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}