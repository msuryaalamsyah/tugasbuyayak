import 'expense.dart';

class RecurringExpense extends Expense {
  String frequency;

  @override
  String get type => "recurring";

  RecurringExpense({
    required int id,
    required String description,
    required double amount,
    required this.frequency,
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

  // ➤➤➤ WAJIB ADA AGAR loadFromFile tidak error
  factory RecurringExpense.fromJson(Map<String, dynamic> json) {
    return RecurringExpense(
      id: json["id"],
      description: json["description"],
      amount: json["amount"],
      frequency: json["frequency"],
      category: json["category"],
      date: DateTime.parse(json["date"]),
      notes: json["notes"],
      isPaid: json["isPaid"] ?? false,
      paymentMethod: json["paymentMethod"],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final base = super.toJson();
    base["frequency"] = frequency;
    return base;
  }

  @override
  void printDetails() {
    print("📌 PENGELUARAN RUTIN");
    super.printDetails();
    print("Frekuensi: $frequency");
  }
}
