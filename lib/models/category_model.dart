import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  final String? id;
  final String userId;
  final String name;
  final String iconName;
  final int colorValue;
  final bool isDefault;
  final DateTime createdAt;

  CategoryModel({
    this.id,
    required this.userId,
    required this.name,
    required this.iconName,
    required this.colorValue,
    this.isDefault = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Color get color => Color(colorValue);

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'name': name,
      'iconName': iconName,
      'colorValue': colorValue,
      'isDefault': isDefault,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map, String id) {
    return CategoryModel(
      id: id,
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      iconName: map['iconName'] ?? 'category',
      colorValue: map['colorValue'] ?? Colors.blue.value,
      isDefault: map['isDefault'] ?? false,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  CategoryModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? iconName,
    int? colorValue,
    bool? isDefault,
    DateTime? createdAt,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      iconName: iconName ?? this.iconName,
      colorValue: colorValue ?? this.colorValue,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Default categories
  static List<CategoryModel> defaultCategories(String userId) {
    return [
      CategoryModel(
        userId: userId,
        name: 'Food',
        iconName: 'restaurant',
        colorValue: Colors.orange.value,
        isDefault: true,
      ),
      CategoryModel(
        userId: userId,
        name: 'Transport',
        iconName: 'directions_car',
        colorValue: Colors.blue.value,
        isDefault: true,
      ),
      CategoryModel(
        userId: userId,
        name: 'Entertainment',
        iconName: 'movie',
        colorValue: Colors.purple.value,
        isDefault: true,
      ),
      CategoryModel(
        userId: userId,
        name: 'Shopping',
        iconName: 'shopping_bag',
        colorValue: Colors.pink.value,
        isDefault: true,
      ),
      CategoryModel(
        userId: userId,
        name: 'Health',
        iconName: 'local_hospital',
        colorValue: Colors.red.value,
        isDefault: true,
      ),
      CategoryModel(
        userId: userId,
        name: 'Bills',
        iconName: 'receipt',
        colorValue: Colors.brown.value,
        isDefault: true,
      ),
      CategoryModel(
        userId: userId,
        name: 'Salary',
        iconName: 'attach_money',
        colorValue: Colors.green.value,
        isDefault: true,
      ),
      CategoryModel(
        userId: userId,
        name: 'Other',
        iconName: 'category',
        colorValue: Colors.grey.value,
        isDefault: true,
      ),
    ];
  }
}
