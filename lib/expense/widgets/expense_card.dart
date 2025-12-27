import 'package:flutter/material.dart';

class ExpenseCard extends StatelessWidget {
  final String title;
  final double amount;
  final String paidBy;
  final bool isSettled;
  final VoidCallback onDelete;
  final VoidCallback onSettle;

  const ExpenseCard({
    super.key,
    required this.title,
    required this.amount,
    required this.paidBy,
    required this.isSettled,
    required this.onDelete,
    required this.onSettle,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '\$${amount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),

            Text('Paid by: $paidBy'),

            const SizedBox(height: 6),

            Text(
              isSettled ? 'Settled ✅' : 'Unsettled ❌',
              style: TextStyle(
                color: isSettled ? Colors.green : Colors.red,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (!isSettled)
                  TextButton(onPressed: onSettle, child: const Text('settle')),

                TextButton(
                  onPressed: onDelete,
                  child: const Text(
                    'Delete',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
