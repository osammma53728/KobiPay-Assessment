import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/transaction_model.dart';


class TransactionRepository {
const TransactionRepository();

Future<List<TransactionModel>> fetchTransactionsFromAssets() async {

await Future.delayed(const Duration(milliseconds: 600));
  final jsonString = await rootBundle.loadString('assets/transactions/transactions.json');
  final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
    return jsonList.map((e) => TransactionModel.fromJson(e as Map<String, dynamic>)).toList();
}
}