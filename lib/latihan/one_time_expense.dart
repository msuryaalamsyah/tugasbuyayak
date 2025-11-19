import 'expense.dart';

class OneTimeExpense extends Expense {
  @override
  String get type => "one_time";

  OneTimeExpense({
    required int id,
    required String description,
    required double amount,
    required String category,
    DateTime? date,
    String? notes,
    bool isPaid = false,
    String? paymentMethod,
  }) : super(
          id: id,
          description: description,
          amount: amount,
          category: category,
          date: date,
          notes: notes,
          isPaid: isPaid,
          paymentMethod: paymentMethod,
        );

  // ➤➤➤ WAJIB UNTUK LOAD FILE
  factory OneTimeExpense.fromJson(Map<String, dynamic> json) {
    return OneTimeExpense(
      id: json["id"],
      description: json["description"],
      amount: json["amount"],
      category: json["category"],
      date: DateTime.parse(json["date"]),
      notes: json["notes"],
      isPaid: json["isPaid"] ?? false,
      paymentMethod: json["paymentMethod"],
    );
  }
}
