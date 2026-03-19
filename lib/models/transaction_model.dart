enum TransactionType { income, bill, expense, savings, debt }

class TransactionModel {
  final String id;
  final String householdId;
  final String userId;
  final TransactionType type;
  final String category;
  final String categoryAr;
  final double plannedAmount;
  final double actualAmount;
  final String description;
  final DateTime date;
  final String paymentMethod;

  TransactionModel({
    required this.id,
    required this.householdId,
    required this.userId,
    required this.type,
    required this.category,
    required this.categoryAr,
    required this.plannedAmount,
    required this.actualAmount,
    this.description = '',
    required this.date,
    this.paymentMethod = '',
  });

  TransactionModel copyWith({
    String? id,
    String? householdId,
    String? userId,
    TransactionType? type,
    String? category,
    String? categoryAr,
    double? plannedAmount,
    double? actualAmount,
    String? description,
    DateTime? date,
    String? paymentMethod,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      householdId: householdId ?? this.householdId,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      category: category ?? this.category,
      categoryAr: categoryAr ?? this.categoryAr,
      plannedAmount: plannedAmount ?? this.plannedAmount,
      actualAmount: actualAmount ?? this.actualAmount,
      description: description ?? this.description,
      date: date ?? this.date,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'householdId': householdId,
      'userId': userId,
      'type': type.name,
      'category': category,
      'categoryAr': categoryAr,
      'plannedAmount': plannedAmount,
      'actualAmount': actualAmount,
      'description': description,
      'date': date.toIso8601String(),
      'paymentMethod': paymentMethod,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String,
      householdId: map['householdId'] as String,
      userId: map['userId'] as String,
      type: TransactionType.values.byName(map['type'] as String),
      category: map['category'] as String,
      categoryAr: map['categoryAr'] as String,
      plannedAmount: (map['plannedAmount'] as num).toDouble(),
      actualAmount: (map['actualAmount'] as num).toDouble(),
      description: map['description'] as String? ?? '',
      date: DateTime.parse(map['date'] as String),
      paymentMethod: map['paymentMethod'] as String? ?? '',
    );
  }
}
