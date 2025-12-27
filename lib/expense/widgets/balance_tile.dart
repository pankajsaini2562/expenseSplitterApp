import 'package:flutter/material.dart';

class BalanceTile extends StatelessWidget {
  final String name;
  final double amount;

  const BalanceTile({super.key, required this.name, required this.amount});

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;

    if (amount > 0) {
      color = Colors.green;
      text = 'gets ₹${amount.toStringAsFixed(0)}';
    } else if (amount < 0) {
      color = Colors.red;
      text = 'owes ₹${amount.abs().toStringAsFixed(0)}';
    } else {
      color = Colors.grey;
      text = 'settled';
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
