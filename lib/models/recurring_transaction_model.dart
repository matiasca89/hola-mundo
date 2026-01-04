import 'package:cloud_firestore/cloud_firestore.dart';
import 'transaction_model.dart';

enum RecurringFrequency { daily, weekly, monthly, yearly }

class RecurringTransactionModel {
  final String? id;
  final String userId;
  final double amount;
  final String categoryId;
  final String? description;
  final TransactionType type;
  final RecurringFrequency frequency;
  final DateTime nextDueDate;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;

  RecurringTransactionModel({
    this.id,
    required this.userId,
    required this.amount,
    required this.categoryId,
    this.description,
    required this.type,
    required this.frequency,
    required this.nextDueDate,
    this.isActive = true,
    DateTime? createdAt,
    this.updatedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'amount': amount,
      'categoryId': categoryId,
      'description': description,
      'type': type.name,
      'frequency': frequency.name,
      'nextDueDate': Timestamp.fromDate(nextDueDate),
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  factory RecurringTransactionModel.fromMap(Map<String, dynamic> map, String id) {
    return RecurringTransactionModel(
      id: id,
      userId: map['userId'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      categoryId: map['categoryId'] ?? '',
      description: map['description'],
      type: TransactionType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => TransactionType.expense,
      ),
      frequency: RecurringFrequency.values.firstWhere(
        (e) => e.name == map['frequency'],
        orElse: () => RecurringFrequency.monthly,
      ),
      nextDueDate: (map['nextDueDate'] as Timestamp).toDate(),
      isActive: map['isActive'] ?? true,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      updatedAt:
          map['updatedAt'] != null ? (map['updatedAt'] as Timestamp).toDate() : null,
    );
  }

  RecurringTransactionModel copyWith({
    String? id,
    String? userId,
    double? amount,
    String? categoryId,
    String? description,
    TransactionType? type,
    RecurringFrequency? frequency,
    DateTime? nextDueDate,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RecurringTransactionModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      description: description ?? this.description,
      type: type ?? this.type,
      frequency: frequency ?? this.frequency,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  DateTime getNextDueDate() {
    final now = DateTime.now();
    switch (frequency) {
      case RecurringFrequency.daily:
        return DateTime(now.year, now.month, now.day + 1);
      case RecurringFrequency.weekly:
        return DateTime(now.year, now.month, now.day + 7);
      case RecurringFrequency.monthly:
        return DateTime(now.year, now.month + 1, now.day);
      case RecurringFrequency.yearly:
        return DateTime(now.year + 1, now.month, now.day);
    }
  }
}
