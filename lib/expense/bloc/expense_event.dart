import '../model/expense.dart';

abstract class ExpenseEvent {}

// add expense
class AddExpense extends ExpenseEvent {
  final Expense expense;
  AddExpense(this.expense);
}

class DeleteExpense extends ExpenseEvent {
  final String expenseId;
  DeleteExpense(this.expenseId);
}

class SettleExpense extends ExpenseEvent {
  final String expenseId;
  SettleExpense(this.expenseId);
}
