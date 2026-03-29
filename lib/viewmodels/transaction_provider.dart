import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spendsmart/models/transaction_model.dart';
import 'package:spendsmart/services/firestore_service.dart';

class TransactionProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  List<TransactionModel> _transactions = [];
  StreamSubscription<List<TransactionModel>>? _transactionSubscription;

  List<TransactionModel> get transactions => _transactions;

  TransactionProvider() {
    _init();
  }

  void _init() {
    _auth.authStateChanges().listen((user) {
      if (user != null) {
        _listenToTransactions(user.uid);
      } else {
        _transactionSubscription?.cancel();
        _transactions = [];
        notifyListeners();
      }
    });
  }

  void _listenToTransactions(String uid) {
    _transactionSubscription?.cancel();
    _transactionSubscription = _firestoreService.streamTransactions(uid).listen((transactionsList) {
      _transactions = transactionsList;
      notifyListeners();
    });
  }

  double get totalBalance {
    return _transactions.fold(0.0, (sum, item) {
      if (item.type == 'income') {
        return sum + item.amount;
      } else {
        return sum - item.amount;
      }
    });
  }

  double get totalIncome {
    return _transactions
        .where((item) => item.type == 'income')
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  double get totalExpense {
    return _transactions
        .where((item) => item.type == 'expense')
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    User? user = _auth.currentUser;
    if (user != null) {
      await _firestoreService.addTransaction(user.uid, transaction);
    }
  }

  Future<void> deleteTransaction(String transactionId) async {
    User? user = _auth.currentUser;
    if (user != null) {
      await _firestoreService.deleteTransaction(user.uid, transactionId);
    }
  }

  @override
  void dispose() {
    _transactionSubscription?.cancel();
    super.dispose();
  }
}
