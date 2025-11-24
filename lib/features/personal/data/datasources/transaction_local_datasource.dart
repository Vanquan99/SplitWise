import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exceptions.dart';
import '../models/transaction_model.dart';

abstract class TransactionLocalDataSource {
  Future<List<TransactionModel>> getTransactions();
  Future<void> cacheTransactions(List<TransactionModel> transactions);
  Future<TransactionModel> addTransaction(TransactionModel transaction);
  Future<void> deleteTransaction(String id);
}

class TransactionLocalDataSourceImpl implements TransactionLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const cachedTransactions = 'CACHED_TRANSACTIONS';

  TransactionLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<TransactionModel>> getTransactions() async {
    try {
      final jsonString = sharedPreferences.getString(cachedTransactions);
      if (jsonString != null) {
        final List<dynamic> jsonList = json.decode(jsonString);
        return jsonList
            .map((json) =>
                TransactionModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      throw CacheException(
          message: 'Failed to get transactions: ${e.toString()}');
    }
  }

  @override
  Future<void> cacheTransactions(List<TransactionModel> transactions) async {
    try {
      final jsonList = transactions.map((t) => t.toJson()).toList();
      final jsonString = json.encode(jsonList);
      await sharedPreferences.setString(cachedTransactions, jsonString);
    } catch (e) {
      throw CacheException(
          message: 'Failed to cache transactions: ${e.toString()}');
    }
  }

  @override
  Future<TransactionModel> addTransaction(TransactionModel transaction) async {
    try {
      final transactions = await getTransactions();
      transactions.add(transaction);
      await cacheTransactions(transactions);
      return transaction;
    } catch (e) {
      throw CacheException(
          message: 'Failed to add transaction: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteTransaction(String id) async {
    try {
      final transactions = await getTransactions();
      transactions.removeWhere((t) => t.id == id);
      await cacheTransactions(transactions);
    } catch (e) {
      throw CacheException(
          message: 'Failed to delete transaction: ${e.toString()}');
    }
  }
}
