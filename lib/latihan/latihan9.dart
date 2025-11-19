class Expense {
  String description;
  double amount;
  String category;
  DateTime date;
  String? notes;

  Expense(this.description, this.amount, this.category, this.date, {this.notes});

  Expense.splitBill(
    String desc,
    double totalAmount,
    int people,
  ) : description = '$desc (patungan $people orang)',
      amount = totalAmount / people,
      category = 'Makanan',
      date = DateTime.now(),
      notes = 'Patungan dengan $people orang';

  Expense.tip(
    String desc,
    double baseAmount,
    double tipPercent,
  ) : description = desc,
      amount = baseAmount * (1 + tipPercent / 100),
      category = 'Makanan',
      date = DateTime.now(),
      notes = 'Termasuk tip ${tipPercent}%';

  Expense.recurring(
    this.description,
    this.amount,
    String frequency,
  ) : category = 'Tagihan',
      date = DateTime.now(),
      notes = 'Berulang: $frequency';

  int getWeekNumber() {
    final first = DateTime(date.year, 1, 1);
    final dayOfYear = date.difference(first).inDays + 1;
    return ((dayOfYear - date.weekday + 10) / 7).floor();
  }

  int getQuarter() {
    return ((date.month - 1) ~/ 3) + 1;
  }

  bool isWeekend() {
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }
}

void main() {
  var expense = Expense(
    'Brunch akhir pekan',
    45.00,
    'Makanan',
    DateTime(2025, 10, 11),
  );

  print('Kuartal: ${expense.getQuarter()}');
  print('Akhir pekan? ${expense.isWeekend()}');
  print('Minggu ke: ${expense.getWeekNumber()}');
}
