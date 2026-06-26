import 'package:flutter/material.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {

  String selectedCategory = "Food";
  String selectedPerson = "Arjun";
  String selectedSplitType = "Equal";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Expense"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Expense Title
            TextField(
              decoration: InputDecoration(
                labelText: "Expense Title",
                hintText: "Pizza, Rent, Trip...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Amount
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Amount",
                prefixText: "₹ ",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Category
            DropdownButtonFormField(
              value: selectedCategory,
              decoration: InputDecoration(
                labelText: "Category",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Food",
                  child: Text("Food"),
                ),
                DropdownMenuItem(
                  value: "Travel",
                  child: Text("Travel"),
                ),
                DropdownMenuItem(
                  value: "Rent",
                  child: Text("Rent"),
                ),
                DropdownMenuItem(
                  value: "Entertainment",
                  child: Text("Entertainment"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            // Paid By
            DropdownButtonFormField(
              value: selectedPerson,
              decoration: InputDecoration(
                labelText: "Paid By",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Arjun",
                  child: Text("Arjun"),
                ),
                DropdownMenuItem(
                  value: "Bala",
                  child: Text("Bala"),
                ),
                DropdownMenuItem(
                  value: "Rahul",
                  child: Text("Rahul"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedPerson = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            // Split Type
            DropdownButtonFormField(
              value: selectedSplitType,
              decoration: InputDecoration(
                labelText: "Split Type",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Equal",
                  child: Text("Equal"),
                ),
                DropdownMenuItem(
                  value: "Percentage",
                  child: Text("Percentage"),
                ),
                DropdownMenuItem(
                  value: "Exact Amount",
                  child: Text("Exact Amount"),
                ),
                DropdownMenuItem(
                  value: "Shares",
                  child: Text("Shares"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedSplitType = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(
                    context,
                    {
                      "title": "New Expense",
                      "subtitle": "$selectedPerson paid",
                      "time": "Just Now",
                    },
                  );
                },
                child: const Text(
                  "Add Expense",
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