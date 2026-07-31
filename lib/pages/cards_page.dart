import 'package:flutter/material.dart';
import '../widgets/top_header.dart';

class CardsPage extends StatelessWidget {
 CardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopHeader(),
            _buildTitle(),
            _buildCreditCard(),
            _buildActionButtons(),
            _buildLinkedAccountsTitle(),
            _buildLinkedAccountRow(),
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
      "My Cards",
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    ),
  );
}

Widget _buildCreditCard() {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(20),
    height: 220,
    width: double.infinity,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [const Color.fromARGB(255, 25, 0, 255), const Color(0xFF1C2331)],
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 40,
              height: 28,
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            const Text(
              "AMAR BANK",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                fontSize: 18,
              ),
            ),
          ],
        ),
        const Text(
          "4567  ****  ****  1234",
          style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _CardDetail(label: "CARD HOLDER", value: "Sifaul Islam"),
            _CardDetail(label: "EXPIRES", value: "12/28", alignRight: true),
          ],
        ),
      ],
    ),
  );
}

class _CardDetail extends StatelessWidget {
  final String label;
  final String value;
  final bool alignRight;

  const _CardDetail({
    required this.label,
    required this.value,
    this.alignRight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11,fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

Widget _buildActionButtons() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    child: Row(
      children: [
        Expanded(child: _actionButton(Icons.close, "Block")),
        const SizedBox(width: 12),
        Expanded(child: _actionButton(Icons.credit_card, "Details")),
        const SizedBox(width: 12),
        Expanded(child: _actionButton(Icons.info_outline, "Limit")),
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
          color: Colors.black.withValues(alpha: 0.0),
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

Widget _buildLinkedAccountsTitle() {
  return const Padding(
    padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
    child: Text(
      "Linked Accounts",
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  );
}

Widget _buildLinkedAccountRow() {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)],
    ),
    child: Row(
      children: [
        const CircleAvatar(
          backgroundColor: Color(0xFFDCE4FF),
          child: Text("S", style: TextStyle(color: Color(0xFF5B4FE9))),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Shared Savings", style: TextStyle(fontWeight: FontWeight.w600)),
              Text("\$5,500.00", style: TextStyle(color: Colors.black54)),
            ],
          ),
        ),
        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      ],
    ),
  );
}