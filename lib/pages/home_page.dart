import 'package:flutter/material.dart';
import '../widgets/top_header.dart';


class Transaction {
  final String icon;
  final String title;
  final String subtitle;
  final String amount;
  final Color amountColor;

  Transaction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
  });
}



class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopHeader(),
            _buildBalanceCard(),
            _buildQuickActions(),
            _buildTransactionsHeader(),
            _buildTransactionList(),
            // Add other widgets for the home page here
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF5B4FE9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: const [
              Text(
                "Total Balance",
                style: TextStyle(color: Colors.white),
              ),
              Icon(Icons.account_balance_wallet_outlined, color: Colors.white),
            ],
          ),
          const SizedBox(height: 8),
          RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: "\$8,945",
                  style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                ),
                TextSpan(
                  text: ".32",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.white24),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Savings: \$5,500", style: TextStyle(color: Colors.white)),
              Row(
                children: [
                  Text("Last 30 days: +\$300", style: TextStyle(color: Colors.white)),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_upward, color: Colors.white, size: 16),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildQuickActions() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Row(
      children: [
        Expanded(child: _actionButton(Icons.arrow_upward, "Transfer")),
        const SizedBox(width: 12),
        Expanded(child: _actionButton(Icons.monetization_on_outlined, "Pay Bills")),
        const SizedBox(width: 12),
        Expanded(child: _actionButton(Icons.link, "Invest")),
      ],
    ),
  );
}

  Widget _actionButton(IconData icon, String label) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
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
      children: [
        CircleAvatar(
          backgroundColor: const Color(0xFFEDEBFC),
          child: Icon(icon, color: const Color(0xFF5B4FE9)),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    ),
  );
 }
  Widget _buildTransactionsHeader() {
  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text("Recent Transactions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text("View All", style: TextStyle(color: Color(0xFF5B4FE9), fontWeight: FontWeight.w600)),
      ],
    ),
  );
 }
  final List<Transaction> _transactions = [
  Transaction(icon: "🎬", title: "Netflix Subscription", subtitle: "Entertainment • Today", amount: "\$19.99", amountColor: Colors.red),
  Transaction(icon: "☕", title: "Coffee Shop", subtitle: "Food & Drink • Today", amount: "\$4.50", amountColor: Colors.red),
  Transaction(icon: "💰", title: "Salary Deposit", subtitle: "Income • Yesterday", amount: "+\$3500.00", amountColor: Colors.green),
  Transaction(icon: "🛒", title: "Grocery Store", subtitle: "Shopping • Yesterday", amount: "\$55.80", amountColor: Colors.red),
  Transaction(icon: "🛒", title: "Amazon Purchase", subtitle: "Shopping • 2 days ago", amount: "\$120.45", amountColor: Colors.red),
 ];
  Widget _buildTransactionList() {
  return Column(
    children: _transactions.map((tx) => _transactionTile(tx)).toList(),
  );
}

Widget _transactionTile(Transaction tx) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey.shade200,
          child: Text(tx.icon, style: const TextStyle(fontSize: 18)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tx.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(tx.subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            ],
          ),
        ),
        Text(tx.amount, style: TextStyle(color: tx.amountColor, fontWeight: FontWeight.bold)),
      ],
    ),
  );
 }
} 