class Expense {
  int id;
  String description;
  double amount;
  String category;
  DateTime date;
  String? notes;

  bool isPaid;
  String? paymentMethod;

  String get type => "regular";

  Expense({
    required this.id,
    required this.description,
    required this.amount,
    required this.category,
    DateTime? date,
    this.notes,
    this.isPaid = false,
    this.paymentMethod,
  }) : date = date ?? DateTime.now();

  // ---------- SUMMARY ----------
  String get summary {
    final paid = isPaid ? "✔" : "✗";
    return "[$id] $description | $category | Rp ${amount.toStringAsFixed(2)} | $paid";
  }

  // ---------- PRINT DETAILS ----------
  void printDetails() {
    print("📌 PENGELUARAN REGULER");
    print("ID: $id");
    print("Deskripsi: $description");
    print("Kategori: $category");
    print("Jumlah: Rp ${amount.toStringAsFixed(2)}");
    print("Tanggal: ${date.toString().split(' ')[0]}");

    if (notes != null) print("Catatan: $notes");

    print("Status bayar: ${isPaid ? "Sudah ✔" : "Belum ✗"}");
    if (isPaid && paymentMethod != null) {
      print("Metode pembayaran: $paymentMethod");
    }
  }

  // ---------- JSON SAVE ----------
  Map<String, dynamic> toJson() {
    return {
      "type": type,
      "id": id,
      "description": description,
      "amount": amount,
      "category": category,
      "date": date.toIso8601String(),
      "notes": notes,
      "isPaid": isPaid,
      "paymentMethod": paymentMethod,
    };
  }

  // ---------- JSON LOAD ----------
  static Expense fromJson(Map<String, dynamic> json) {
    return Expense(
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
