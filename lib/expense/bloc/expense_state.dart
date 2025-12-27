import 'package:flutter/foundation.dart';

import '../model/expense.dart';

class ExpenseState {
  final List<Expense> expenses;
  final Map<String, double> balances;
  final double totalExpense;

  ExpenseState({
    required this.expenses,
    required this.balances,
    required this.totalExpense,
  });

  //initial state
  factory ExpenseState.initial() {
    return ExpenseState(expenses: [], balances: {}, totalExpense: 0);
  }

  //create new state after updating value

  ExpenseState copyWith({
    List<Expense>? expenses,
    Map<String, double>? balances,
    double? totalExpense,
  }) {
    return ExpenseState(
      expenses: expenses ?? this.expenses,
      balances: balances ?? this.balances,
      totalExpense: totalExpense ?? this.totalExpense,
    );
  }
}
