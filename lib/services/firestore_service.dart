import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spendsmart/models/transaction_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Add Transaction
  Future<void> addTransaction(String uid, TransactionModel transaction) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('transactions')
        .doc(transaction.id)
        .set(transaction.toMap());
  }

  // Stream Transactions
  Stream<List<TransactionModel>> streamTransactions(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('transactions')
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TransactionModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Delete Transaction
  Future<void> deleteTransaction(String uid, String transactionId) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('transactions')
        .doc(transactionId)
        .delete();
  }
}
