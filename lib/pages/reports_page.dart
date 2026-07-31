import 'package:flutter/material.dart';
import '../widgets/top_header.dart';

class SpendingCategory {
  final String label;
  final double amount;
  final double percent;
  final Color color;

  SpendingCategory({
    required this.label,
    required this.amount,
    required this.percent,
    required this.color,
  });
}

class ReportsPage extends StatelessWidget {
  ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopHeader(),
            _buildTitle(),
            _buildExpensesCard(),
            _buildSpendingBreakdownCard(),
          ],
        ),
      ),
    );
  }
}

Widget _buildTitle() {
  return const Padding(
    padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
    child: Text(
      "Monthly Spending Report",
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
  );
}


Widget _buildExpensesCard() {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(16),
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 4),
            ),
          ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Total Expenses (Last 30 days)", style: TextStyle(color: Colors.grey.shade600)),
        const SizedBox(height: 6),
        const Text(
          "-\$1270.00",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.red),
        ),
        const SizedBox(height: 6),
        Row(
          children: const [
            Icon(Icons.arrow_upward, color: Colors.red, size: 16),
            SizedBox(width: 4),
            Text("Up 12% from last month", style: TextStyle(color: Colors.red)),
          ],
        ),
      ],
    ),
  );
}

Widget _buildSpendingBreakdownCard() {
  return Container(
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.all(16),
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 8,
          spreadRadius: 1,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Spending Breakdown", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        ..._categories.map((cat) => _buildCategoryRow(cat)).toList(),
      ],
    ),
  );
}

Widget _buildCategoryRow(SpendingCategory cat) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(cat.label),
            Text(
              "\$${cat.amount.toStringAsFixed(2)} (${(cat.percent * 100).toInt()}%)",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: cat.percent,
            color: cat.color,
            backgroundColor: Colors.grey.shade200,
            minHeight: 8,
          ),
        ),
      ],
    ),
  );
}

final List<SpendingCategory> _categories = [
  SpendingCategory(label: "Food & Drink", amount: 450, percent: 0.35, color: Colors.red),
  SpendingCategory(label: "Shopping", amount: 320, percent: 0.25, color: Colors.deepPurple),
  SpendingCategory(label: "Housing", amount: 280, percent: 0.22, color: Colors.amber),
  SpendingCategory(label: "Transport", amount: 150, percent: 0.12, color: Colors.green),
  SpendingCategory(label: "Other", amount: 70, percent: 0.06, color: Colors.grey),
]; 