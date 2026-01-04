import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/transaction_model.dart';
import '../models/category_model.dart';
import '../models/budget_model.dart';
import '../models/recurring_transaction_model.dart';
import '../models/user_profile_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ==================== TRANSACTIONS ====================

  // Add transaction
  Future<String> addTransaction(TransactionModel transaction) async {
    final docRef = await _firestore.collection('transactions').add(transaction.toMap());
    return docRef.id;
  }

  // Update transaction
  Future<void> updateTransaction(TransactionModel transaction) async {
    if (transaction.id == null) return;
    await _firestore
        .collection('transactions')
        .doc(transaction.id)
        .update(transaction.copyWith(updatedAt: DateTime.now()).toMap());
  }

  // Delete transaction
  Future<void> deleteTransaction(String transactionId) async {
    await _firestore.collection('transactions').doc(transactionId).delete();
  }

  // Get transactions stream
  Stream<List<TransactionModel>> getTransactionsStream(String userId) {
    return _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TransactionModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Get transactions by date range
  Stream<List<TransactionModel>> getTransactionsByDateRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) {
    return _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
        .where('date', isLessThanOrEqualTo: Timestamp.fromDate(endDate))
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TransactionModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // ==================== CATEGORIES ====================

  // Add category
  Future<String> addCategory(CategoryModel category) async {
    final docRef = await _firestore.collection('categories').add(category.toMap());
    return docRef.id;
  }

  // Update category
  Future<void> updateCategory(CategoryModel category) async {
    if (category.id == null) return;
    await _firestore.collection('categories').doc(category.id).update(category.toMap());
  }

  // Delete category
  Future<void> deleteCategory(String categoryId) async {
    await _firestore.collection('categories').doc(categoryId).delete();
  }

  // Get categories stream
  Stream<List<CategoryModel>> getCategoriesStream(String userId) {
    return _firestore
        .collection('categories')
        .where('userId', isEqualTo: userId)
        .orderBy('name')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CategoryModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // ==================== BUDGETS ====================

  // Add or update budget
  Future<String> setBudget(BudgetModel budget) async {
    // Check if budget already exists for this category and month
    final existing = await _firestore
        .collection('budgets')
        .where('userId', isEqualTo: budget.userId)
        .where('categoryId', isEqualTo: budget.categoryId)
        .where('month', isEqualTo: budget.month)
        .where('year', isEqualTo: budget.year)
        .get();

    if (existing.docs.isNotEmpty) {
      // Update existing
      await _firestore
          .collection('budgets')
          .doc(existing.docs.first.id)
          .update(budget.copyWith(updatedAt: DateTime.now()).toMap());
      return existing.docs.first.id;
    } else {
      // Create new
      final docRef = await _firestore.collection('budgets').add(budget.toMap());
      return docRef.id;
    }
  }

  // Delete budget
  Future<void> deleteBudget(String budgetId) async {
    await _firestore.collection('budgets').doc(budgetId).delete();
  }

  // Get budgets stream
  Stream<List<BudgetModel>> getBudgetsStream(
    String userId,
    int month,
    int year,
  ) {
    return _firestore
        .collection('budgets')
        .where('userId', isEqualTo: userId)
        .where('month', isEqualTo: month)
        .where('year', isEqualTo: year)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => BudgetModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // ==================== RECURRING TRANSACTIONS ====================

  // Add recurring transaction
  Future<String> addRecurringTransaction(
    RecurringTransactionModel recurring,
  ) async {
    final docRef = await _firestore.collection('recurring').add(recurring.toMap());
    return docRef.id;
  }

  // Update recurring transaction
  Future<void> updateRecurringTransaction(
    RecurringTransactionModel recurring,
  ) async {
    if (recurring.id == null) return;
    await _firestore
        .collection('recurring')
        .doc(recurring.id)
        .update(recurring.copyWith(updatedAt: DateTime.now()).toMap());
  }

  // Delete recurring transaction
  Future<void> deleteRecurringTransaction(String recurringId) async {
    await _firestore.collection('recurring').doc(recurringId).delete();
  }

  // Get recurring transactions stream
  Stream<List<RecurringTransactionModel>> getRecurringTransactionsStream(
    String userId,
  ) {
    return _firestore
        .collection('recurring')
        .where('userId', isEqualTo: userId)
        .where('isActive', isEqualTo: true)
        .orderBy('nextDueDate')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => RecurringTransactionModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // ==================== USER PROFILE ====================

  // Get user profile
  Future<UserProfileModel?> getUserProfile(String userId) async {
    final doc = await _firestore.collection('users').doc(userId).get();
    if (doc.exists) {
      return UserProfileModel.fromMap(doc.data()!, doc.id);
    }
    return null;
  }

  // Update user profile
  Future<void> updateUserProfile(UserProfileModel profile) async {
    await _firestore
        .collection('users')
        .doc(profile.id)
        .update(profile.copyWith(updatedAt: DateTime.now()).toMap());
  }

  // Get user profile stream
  Stream<UserProfileModel?> getUserProfileStream(String userId) {
    return _firestore.collection('users').doc(userId).snapshots().map((doc) {
      if (doc.exists) {
        return UserProfileModel.fromMap(doc.data()!, doc.id);
      }
      return null;
    });
  }
}
