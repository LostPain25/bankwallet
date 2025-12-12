class AccountModel {
  final String id;
  final String name;
  final String currency;
  final double balance;

  AccountModel({
    required this.id,
    required this.name,
    required this.currency,
    required this.balance,
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      id: json['id'].toString(),
      name: json['name'] ?? "",
      currency: json['currency'] ?? "",
      balance: double.tryParse(
            (json['balanceCurrent'] ?? json['balance_current'] ?? 0).toString(),
          ) ??
          0.0,
    );
  }
}
