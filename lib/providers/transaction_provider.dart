import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../services/firestore_service.dart';

class TransactionProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<TransactionModel> _transactions = [];
  bool _isLoading = false;
  String? _errorMessage;
  DateTime? _filterStartDate;
  DateTime? _filterEndDate;
  String? _filterCategoryId;
  TransactionType? _filterType;

  List<TransactionModel> get transactions {
    var filtered = _transactions;

    if (_filterCategoryId != null) {
      filtered = filtered
          .where((t) => t.categoryId == _filterCategoryId)
          .toList();
    }

    if (_filterType != null) {
      filtered = filtered.where((t) => t.type == _filterType).toList();
    }

    return filtered;
  }

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<TransactionModel> get expenses =>
      _transactions.where((t) => t.type == TransactionType.expense).toList();

  List<TransactionModel> get incomes =>
      _transactions.where((t) => t.type == TransactionType.income).toList();

  double get totalExpenses => expenses.fold(0, (sum, t) => sum + t.amount);

  double get totalIncome => incomes.fold(0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpenses;

  void setFilter({
    DateTime? startDate,
    DateTime? endDate,
    String? categoryId,
    TransactionType? type,
  }) {
    _filterStartDate = startDate;
    _filterEndDate = endDate;
    _filterCategoryId = categoryId;
    _filterType = type;
    notifyListeners();
  }

  void clearFilter() {
    _filterStartDate = null;
    _filterEndDate = null;
    _filterCategoryId = null;
    _filterType = null;
    notifyListeners();
  }

  void listenToTransactions(String userId) {
    if (_filterStartDate != null && _filterEndDate != null) {
      _firestoreService
          .getTransactionsByDateRange(userId, _filterStartDate!, _filterEndDate!)
          .listen((transactions) {
        _transactions = transactions;
        notifyListeners();
      });
    } else {
      _firestoreService.getTransactionsStream(userId).listen((transactions) {
        _transactions = transactions;
        notifyListeners();
      });
    }
  }

  Future<bool> addTransaction(TransactionModel transaction) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _firestoreService.addTransaction(transaction);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateTransaction(TransactionModel transaction) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _firestoreService.updateTransaction(transaction);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteTransaction(String transactionId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _firestoreService.deleteTransaction(transactionId);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  List<TransactionModel> getTransactionsByCategory(String categoryId) {
    return _transactions.where((t) => t.categoryId == categoryId).toList();
  }

  List<TransactionModel> getTransactionsByDateRange(
    DateTime start,
    DateTime end,
  ) {
    return _transactions
        .where((t) =>
            t.date.isAfter(start.subtract(const Duration(days: 1))) &&
            t.date.isBefore(end.add(const Duration(days: 1))))
        .toList();
  }

  Map<String, double> getExpensesByCategory() {
    final Map<String, double> result = {};
    for (var transaction in expenses) {
      result[transaction.categoryId] =
          (result[transaction.categoryId] ?? 0) + transaction.amount;
    }
    return result;
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
