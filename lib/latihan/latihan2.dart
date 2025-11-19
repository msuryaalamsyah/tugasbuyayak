class Expense {
  String category;
  double amount;
  DateTime date;

  Expense({
    required this.category,
    required this.amount,
    required this.date,
  });

  bool isThisMonth() {
    DateTime now = DateTime.now();
    return date.year == now.year && date.month == now.month;
  }

  bool isFood() {
    return category == 'Makanan';
  }

  int getDaysAgo() {
    DateTime now = DateTime.now();
    return now.difference(date).inDays;
  }
}

void main() {
  DateTime today = DateTime.now();

  DateTime aWeekAgo = today.subtract(Duration(days: 7));
  
  var foodExpense = Expense(
    category: 'Makanan',
    amount: 75000,
    date: aWeekAgo, 
  );
  
  DateTime lastMonth = DateTime(today.year, today.month - 1, today.day);
  var tripExpense = Expense(
    category: 'Transport',
    amount: 150000,
    date: lastMonth,
  );
  
  print("--- Laporan Food Expense ---");
  print("Kategori: ${foodExpense.category}");
  print("Apakah ini bulan ini? ${foodExpense.isThisMonth()}");
  print("Apakah ini Makanan? ${foodExpense.isFood()}");
  print("Berapa hari lalu: ${foodExpense.getDaysAgo()} hari\n");
  
  print("--- Laporan Trip Expense ---");
  print("Kategori: ${tripExpense.category}");
  print("Apakah ini bulan ini? ${tripExpense.isThisMonth()}");
  print("Apakah ini Makanan? ${tripExpense.isFood()}");
  print("Berapa hari lalu: ${tripExpense.getDaysAgo()} hari");
}