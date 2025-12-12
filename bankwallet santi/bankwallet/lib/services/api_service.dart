import 'dart:convert';
import 'package:bankwallet/models/account_model.dart';
import 'package:bankwallet/models/balance_model.dart';
import 'package:bankwallet/models/transaction_model.dart';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
final String baseUrl = "http://10.0.5.154:8080/api";

  Future<UserModel?> login(String correo, String contrasena) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "correo": correo,
        "contrasena": contrasena,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return UserModel.fromJson(data);
    } else {
      return null; // Manejo de error
    }
  }

  Future<UserModel?> register(String nombre, String correo, String contrasena) async {
  final response = await http.post(
    Uri.parse("$baseUrl/register"),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "nombre": nombre,
      "correo": correo,
      "contrasena": contrasena,
    }),
  );

  final data = jsonDecode(response.body);

  if (response.statusCode == 200) {
    return UserModel.fromJson(data);
   } else  {
    throw Exception(data['error'] ?? "Error desconocido en registro");
   }
 }

 Future<List<AccountModel>> getAccounts() async {
  final response = await http.get(Uri.parse("$baseUrl/accounts"));

  if (response.statusCode == 200) {
    final List data = jsonDecode(response.body);
    return data.map((e) => AccountModel.fromJson(e)).toList();
  } else {
    throw Exception("Error obteniendo cuentas");
  }
}

Future<List<TransactionModel>> getTransactions() async {
  final response = await http.get(Uri.parse("$baseUrl/transactions"));

  if (response.statusCode == 200) {
    final List data = jsonDecode(response.body);
    return data.map((e) => TransactionModel.fromJson(e)).toList();
  } else {
    throw Exception("Error obteniendo transacciones");
  }
}

Future<List<BalanceHistoryModel>> getBalances(String accountId) async {
  final response = await http.get(Uri.parse("$baseUrl/balances/$accountId"));

  if (response.statusCode != 200) {
    throw Exception("Error al obtener balances");
  }

  final List<dynamic> data = json.decode(response.body);
  return data.map((x) => BalanceHistoryModel.fromJson(x)).toList();
}

 
}
