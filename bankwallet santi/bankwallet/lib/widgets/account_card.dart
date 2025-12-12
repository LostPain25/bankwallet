import 'package:flutter/material.dart';
import '../models/account_model.dart';

class AccountCard extends StatelessWidget {
  final AccountModel account;

  const AccountCard({super.key, required this.account});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.account_balance),
        title: Text(account.name),
        subtitle: Text("Saldo: ${account.balance} ${account.currency}"),
      ),
    );
  }
}