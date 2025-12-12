class TransactionModel {
  final String id;
  final String description;
  final String date;
  final double amount;

  TransactionModel({
    required this.id,
    required this.description,
    required this.date,
    required this.amount,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'].toString(),
      description: json['description'] ?? "",
      date: json['collectedAt'] ?? json['collected_at'] ?? "",
      amount: double.tryParse((json['amount'] ?? 0).toString()) ?? 0.0,
    );
  }
}
