class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  Expense(this.description, this.amount, this.category, this.date);

  void printDetails() {
    print('Deskripsi: $description');
    print('Jumlah: Rp${amount.toStringAsFixed(2)}');
    print('Kategori: $category');
    print('Tanggal: $date');
  }
}

class BusinessExpense extends Expense {
  String client;
  bool isReimbursable;

  BusinessExpense({
    required String description,
    required double amount,
    required String category,
    required this.client,
    this.isReimbursable = true,
  }) : super(description, amount, category, DateTime.now());

  @override
  void printDetails() {
    print('💼 PENGELUARAN BISNIS');
    super.printDetails();
    print('Klien: $client');
    print('Reimbursable: ${isReimbursable ? "Ya" : "Tidak"}');
  }
}

// --- MAIN ---
void main() {
  var expense = BusinessExpense(
    description: 'Makan siang klien',
    amount: 85.0,
    category: 'Makan',
    client: 'PT Acme',
  );

  expense.printDetails();
}
