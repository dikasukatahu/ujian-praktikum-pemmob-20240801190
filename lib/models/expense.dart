class Expense {
  final int id;
  final String title;
  final int amount;
  final double latitude;
  final double longitude;
  final bool isSimulated;

  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.latitude,
    required this.longitude,
    this.isSimulated = false,
  });

  // Konversi JSON ke objek Expense dengan simulasi amount = id * 10000 jika kosong
  factory Expense.fromJson(Map<String, dynamic> json) {
    final int parsedId = (json['id'] as num?)?.toInt() ?? 0;
    final bool hasAmount = json['amount'] != null;
    final int parsedAmount = hasAmount
        ? (json['amount'] as num).toInt()
        : parsedId * 10000;

    return Expense(
      id: parsedId,
      title: (json['title'] as String?) ?? '',
      amount: parsedAmount,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      isSimulated: (json['isSimulated'] as bool?) ?? !hasAmount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'latitude': latitude,
      'longitude': longitude,
      'isSimulated': isSimulated,
    };
  }

  // Menghitung total seluruh nominal pengeluaran
  static int calculateTotal(List<Expense> expenses) {
    return expenses.fold(0, (sum, item) => sum + item.amount);
  }
}
