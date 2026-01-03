import 'package:cloud_firestore/cloud_firestore.dart';

enum TransactionType { expense, income }

class TransactionModel {
  final String? id;
  final String userId;
  final double amount;
  final String categoryId;
  final String? description;
  final DateTime date;
  final TransactionType type;
  final DateTime createdAt;
  final DateTime? updatedAt;

  TransactionModel({
    this.id,
    required this.userId,
    required this.amount,
    required this.categoryId,
    this.description,
    required this.date,
    required this.type,
    DateTime? createdAt,
    this.updatedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'amount': amount,
      'categoryId': categoryId,
      'description': description,
      'date': Timestamp.fromDate(date),
      'type': type.name,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map, String id) {
    return TransactionModel(
      id: id,
      userId: map['userId'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      categoryId: map['categoryId'] ?? '',
      description: map['description'],
      date: (map['date'] as Timestamp).toDate(),
      type: TransactionType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => TransactionType.expense,
      ),
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      updatedAt:
          map['updatedAt'] != null ? (map['updatedAt'] as Timestamp).toDate() : null,
    );
  }

  TransactionModel copyWith({
    String? id,
    String? userId,
    double? amount,
    String? categoryId,
    String? description,
    DateTime? date,
    TransactionType? type,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      description: description ?? this.description,
      date: date ?? this.date,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
