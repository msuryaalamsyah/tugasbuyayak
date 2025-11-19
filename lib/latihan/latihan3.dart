class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  bool isThisMonth() {
    final now = DateTime.now();
    return date.month == now.month && date.year == now.year;
  }

  bool isMajorExpense() => amount > 100;

  String getSummary() {
    return '$description - \$${amount.toStringAsFixed(2)} (${category}) pada ${date.toIso8601String().substring(0, 10)}';
  }
}

void main() {
  var expenses = [
    Expense(
      description: 'Groceries',
      amount: 72.40,
      category: 'Makanan',
      date: DateTime(2025, 11, 10),
    ),
    Expense(
      description: 'Dinner',
      amount: 28.99,
      category: 'Makanan',
      date: DateTime(2025, 11, 11),
    ),
    Expense(
      description: 'Gasoline',
      amount: 45.00,
      category: 'Transport',
      date: DateTime(2025, 11, 12),
    ),
    Expense(
      description: 'New Keyboard',
      amount: 149.99,
      category: 'Elektronik',
      date: DateTime(2025, 11, 13),
    ),
    Expense(
      description: 'Coffee',
      amount: 4.80,
      category: 'Makanan',
      date: DateTime(2025, 11, 14),
    ),
  ];

  print('--- PENGELUARAN BULAN INI ---');
  for (var e in expenses) {
    if (e.isThisMonth()) {
      print(e.getSummary());
    }
  }

  double foodTotal = 0;
  for (var e in expenses) {
    if (e.category == 'Makanan') {
      foodTotal += e.amount;
    }
  }
  print('\nTotal pengeluaran makanan: \$${foodTotal.toStringAsFixed(2)}');

  Expense? biggest;
  for (var e in expenses) {
    if (biggest == null || e.amount > biggest.amount) {
      biggest = e;
    }
  }
  print('Pengeluaran terbesar: ${biggest?.getSummary()}');

  int majorCount = 0;
  for (var e in expenses) {
    if (e.isMajorExpense()) {
      majorCount++;
    }
  }
  print('Jumlah pengeluaran besar: $majorCount');
}
