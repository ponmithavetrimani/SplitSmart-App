import 'package:flutter/material.dart';
import 'app_theme.dart';

class ExpenseHistoryScreen extends StatelessWidget {
  const ExpenseHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
            size: 18,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Expense History", style: AppText.heading),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        physics: const BouncingScrollPhysics(),
        children: const [
          _ExpenseTile(
            icon: Icons.fastfood_rounded,
            color: AppColors.amber,
            title: "Pizza",
            paidBy: "Arjun",
            category: "Food",
            date: "22 Jun 2026",
            amount: "₹1,000",
          ),
          SizedBox(height: 12),
          _ExpenseTile(
            icon: Icons.home_rounded,
            color: AppColors.primary,
            title: "Rent",
            paidBy: "Bala",
            category: "Rent",
            date: "20 Jun 2026",
            amount: "₹5,000",
          ),
          SizedBox(height: 12),
          _ExpenseTile(
            icon: Icons.directions_car_rounded,
            color: AppColors.mint,
            title: "Cab Fare",
            paidBy: "Rahul",
            category: "Travel",
            date: "18 Jun 2026",
            amount: "₹750",
          ),
        ],
      ),
    );
  }
}

class _ExpenseTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String paidBy;
  final String category;
  final String date;
  final String amount;

  const _ExpenseTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.paidBy,
    required this.category,
    required this.date,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.subheading),
                const SizedBox(height: 3),
                Text("Paid by $paidBy", style: AppText.caption),
                const SizedBox(height: 1),
                Text(
                  "$category • $date",
                  style: AppText.caption.copyWith(
                    color: AppColors.textSecondary.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: const TextStyle(
              color: AppColors.mint,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}