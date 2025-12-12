class BalanceHistoryModel {
  final String id;
  final String collectedAt;
  final double currentBalance;
  final String accountId;

  BalanceHistoryModel({
    required this.id,
    required this.collectedAt,
    required this.currentBalance,
    required this.accountId,
  });

  factory BalanceHistoryModel.fromJson(Map<String, dynamic> json) {
    return BalanceHistoryModel(
      id: json['id'].toString(),
      collectedAt: json['collectedAt'] ?? json['collected_at'] ?? "",
      currentBalance:
          double.tryParse((json['currentBalance'] ?? json['current_balance'] ?? 0).toString()) ??
              0.0,
      accountId: json['account']?['id']?.toString() ?? "",
    );
  }
}
