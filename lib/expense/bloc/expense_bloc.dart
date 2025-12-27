import './expense_event.dart';
import './expense_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/expense.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  ExpenseBloc() : super(ExpenseState.initial()) {
    on<AddExpense>(_onAddExpense);
    on<DeleteExpense>(_onDeleteExpense);
    on<SettleExpense>(_onSettleExpense);
  }

  /// ➕ ADD EXPENSE
  void _onAddExpense(AddExpense event, Emitter<ExpenseState> emit) {
    final updatedExpenses = List<Expense>.from(state.expenses)
      ..add(event.expense);
    _emitUpdatedState(updatedExpenses, emit);
  }

  /// ❌ DELETE EXPENSE
  void _onDeleteExpense(DeleteExpense event, Emitter<ExpenseState> emit) {
    final updatedExpenses = state.expenses
        .where((expense) => expense.id != event.expenseId)
        .toList();

    _emitUpdatedState(updatedExpenses, emit);
  }

  /// ✅ SETTLE EXPENSE
  void _onSettleExpense(SettleExpense event, Emitter<ExpenseState> emit) {
    final updatedExpenses = state.expenses.map((expense) {
      if (expense.id == event.expenseId) {
        return expense.copyWith(isSettled: true);
      }
      return expense;
    }).toList();

    _emitUpdatedState(updatedExpenses, emit);
  }

  /// 🔁 COMMON STATE UPDATE METHOD
  void _emitUpdatedState(List<Expense> expenses, Emitter<ExpenseState> emit) {
    final balances = _calculateBalances(expenses);
    final total = _calculateTotal(expenses);

    emit(
      state.copyWith(
        expenses: expenses,
        balances: balances,
        totalExpense: total,
      ),
    );
  }

  /// 💰 CALCULATE BALANCES
  Map<String, double> _calculateBalances(List<Expense> expenses) {
    final Map<String, double> balanceMap = {};

    for (final expense in expenses.where((e) => !e.isSettled)) {
      final splitAmount = expense.amount / expense.sharedWith.length;

      /// sab logon ka hissa
      for (final person in expense.sharedWith) {
        balanceMap[person] = (balanceMap[person] ?? 0) - splitAmount;
      }

      /// jisne pay kiya
      balanceMap[expense.paidBy] =
          (balanceMap[expense.paidBy] ?? 0) + expense.amount;
    }

    return balanceMap;
  }

  /// 📊 CALCULATE TOTAL EXPENSE
  double _calculateTotal(List<Expense> expenses) {
    return expenses.fold(0, (sum, expense) => sum + expense.amount);
  }
}
