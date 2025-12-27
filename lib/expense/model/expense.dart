class Expense {
  final String id;
  final String title;
  final double amount;
  final String paidBy;
  final List<String> sharedWith;
  final bool isSettled;
  final DateTime createdAt;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.paidBy,
    required this.sharedWith,
    this.isSettled = false,
    required this.createdAt,
  });

  Expense copyWith({
    String? id,
    String? title,
    double? amount,
    String? paidBy,
    List<String>? sharedWith,
    bool? isSettled,
    DateTime? createdAt,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      paidBy: paidBy ?? this.paidBy,
      sharedWith: sharedWith ?? this.sharedWith,
      isSettled: isSettled ?? this.isSettled,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
