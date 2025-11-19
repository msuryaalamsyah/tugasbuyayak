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

  double getAmountRounded() {
    return amount.roundToDouble();
  }

  double getDailyAverage(int days) {
    if (days <= 0) return 0;
    return amount / days;
  }

  double projectedYearly() {
    return amount * 12;
  }
}

void main() {
  var subscription = Expense(
    'Netflix',
    15.99,
    'Hiburan',
    DateTime.now(),
  );

  print('Dibulatkan: Rp${subscription.getAmountRounded().toStringAsFixed(2)}');
  print('Rata-rata harian (30 hari): Rp${subscription.getDailyAverage(30).toStringAsFixed(2)}');
  print('Proyeksi tahunan: Rp${subscription.projectedYearly().toStringAsFixed(2)}');
}
