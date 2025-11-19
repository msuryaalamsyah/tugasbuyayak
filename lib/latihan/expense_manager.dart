import 'dart:convert';
import 'dart:io';

import 'expense.dart';
import 'recurring_expense.dart';
import 'one_time_expense.dart';

class ExpenseManager {
  final List<Expense> _expenses = [];
  // Variabel _nextId dihapus karena digantikan oleh generateId()

  // -------------------- GENERATE ID (BARU) --------------------
  int generateId() {
    return _expenses.isEmpty ? 1 : _expenses.last.id + 1;
  }

  // -------------------- BASIC GETTERS --------------------
  bool get isEmpty => _expenses.isEmpty;
  int get count => _expenses.length;

  List<Expense> get allExpenses => List.unmodifiable(_expenses);

  double get totalSpending =>
      _expenses.fold(0, (sum, e) => sum + e.amount);

  double get totalUnpaid =>
      _expenses.where((e) => !e.isPaid).fold(0, (s, e) => s + e.amount);

  List<Expense> get unpaid =>
      _expenses.where((e) => !e.isPaid).toList();

  Set<String> get allCategories =>
      _expenses.map((e) => e.category).toSet();

  // -------------------- ADD EXPENSE --------------------
  void addExpense(Expense expense) {
    expense.id = generateId(); // Menggunakan fungsi generateId()
    _expenses.add(expense);
  }

  // -------------------- FIND BY ID --------------------
  Expense? getExpenseById(int id) {
    try {
      return _expenses.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  // -------------------- DELETE --------------------
  void deleteExpense(int id) {
    _expenses.removeWhere((e) => e.id == id);
  }

  // -------------------- UPDATE --------------------
  void updateExpense(
    int id, {
    String? description,
    double? amount,
    String? category,
    String? notes,
  }) {
    final e = getExpenseById(id);
    if (e == null) return;

    if (description != null) e.description = description;
    if (amount != null) e.amount = amount;
    if (category != null) e.category = category;
    if (notes != null) e.notes = notes;
  }

  // -------------------- SEARCH --------------------
  List<Expense> search(String keyword) {
    return _expenses.where((e) =>
        e.description.toLowerCase().contains(keyword.toLowerCase()) ||
        e.category.toLowerCase().contains(keyword.toLowerCase()) ||
        (e.notes?.toLowerCase().contains(keyword.toLowerCase()) ?? false)).
        toList();
  }

  // -------------------- FILTER BY CATEGORY --------------------
  List<Expense> getByCategory(String category) {
    return _expenses.where((e) => e.category == category).toList();
  }

  // -------------------- SORTING --------------------
  List<Expense> get sortedByDateDesc {
    final copy = [..._expenses];
    copy.sort((a, b) => b.date.compareTo(a.date));
    return copy;
  }

  List<Expense> get sortedByAmountDesc {
    final copy = [..._expenses];
    copy.sort((a, b) => b.amount.compareTo(a.amount));
    return copy;
  }

  // -------------------- MARK AS PAID --------------------
  void markAsPaid(int id, String method) {
    final e = getExpenseById(id);
    if (e == null) return;
    e.isPaid = true;
    e.paymentMethod = method;
  }

  // -------------------- REPORTS --------------------
  void printSummary() {
    print('Total Pengeluaran: \$${totalSpending.toStringAsFixed(2)}');
    print('Belum Dibayar:    \$${totalUnpaid.toStringAsFixed(2)}');
  }

  void printCategoryReport() {
    final map = <String, double>{};

    for (final e in _expenses) {
      map[e.category] = (map[e.category] ?? 0) + e.amount;
    }

    map.forEach((cat, total) {
      print('$cat: \$${total.toStringAsFixed(2)}');
    });
  }

  void printMonthlyReport() {
    final map = <String, double>{};

    for (final e in _expenses) {
      final key = '${e.date.year}-${e.date.month.toString().padLeft(2, '0')}';
      map[key] = (map[key] ?? 0) + e.amount;
    }

    map.forEach((month, total) {
      print('$month : \$${total.toStringAsFixed(2)}');
    });
  }

  // -------------------- SAVE & LOAD --------------------
  Future<void> saveToFile() async {
    final file = File('expenses.json');
    final jsonData = _expenses.map((e) => e.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonData));
  }

  Future<void> loadFromFile() async {
    final file = File('expenses.json');

    if (!file.existsSync()) return;

    try {
      final content = await file.readAsString();
      final List data = jsonDecode(content);

      _expenses.clear();
      // Tidak perlu reset _nextId karena generateId bekerja dinamis berdasarkan list

      for (var item in data) {
        Expense e;

        switch (item['type']) {
          case 'recurring':
            e = RecurringExpense.fromJson(item);
            break;

          case 'one_time':
            e = OneTimeExpense.fromJson(item);
            break;

          default:
            e = Expense.fromJson(item);
        }

        _expenses.add(e);
        // Logika update _nextId dihapus, sudah tidak diperlukan
      }
    } catch (_) {
      print('⚠️ Gagal memuat file, format rusak.');
    }
  }
}