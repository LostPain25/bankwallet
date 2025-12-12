import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/account_model.dart';
import '../models/transaction_model.dart';
import '../widgets/account_card.dart';
import '../widgets/transaction_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService apiService = ApiService();
  List<AccountModel> accounts = [];
  List<TransactionModel> transactions = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final accs = await apiService.getAccounts();
      final txs = await apiService.getTransactions();
      setState(() {
        accounts = accs;
        transactions = txs;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error cargando datos: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pantalla Principal")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text("Cuentas",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ...accounts.map((acc) => AccountCard(account: acc)),
                  const SizedBox(height: 24),
                  const Text("Transacciones recientes",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ...transactions.map((tx) => TransactionTile(transaction: tx)),
                ],
              ),
            ),
    );
  }
}