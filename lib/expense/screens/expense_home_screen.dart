import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/expense_bloc.dart';
import '../bloc/expense_event.dart';
import '../bloc/expense_state.dart';
import '../model/expense.dart';
import '../widgets/expense_card.dart';
import '../widgets/balance_tile.dart';

import '../screens/add_expense_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Splitter'), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Balances',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                if (state.balances.isEmpty)
                  const Text('no balance yet')
                else
                  Column(
                    children: state.balances.entries.map((entry) {
                      return BalanceTile(name: entry.key, amount: entry.value);
                    }).toList(),
                  ),

                const SizedBox(height: 25),

                const Text(
                  'Expenses',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                Expanded(
                  child: state.expenses.isEmpty
                      ? const Center(child: Text('No expenses added'))
                      : ListView.builder(
                          itemCount: state.expenses.length,
                          itemBuilder: (context, index) {
                            final expense = state.expenses[index];
                            return ExpenseCard(
                              title: expense.title,
                              amount: expense.amount,
                              paidBy: expense.paidBy,
                              isSettled: expense.isSettled,
                              onDelete: () {
                                context.read<ExpenseBloc>().add(
                                  DeleteExpense(expense.id),
                                );
                              },
                              onSettle: () {
                                context.read<ExpenseBloc>().add(
                                  SettleExpense(expense.id),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
