import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final String id;
  final TransactionType type;
  final double amount;
  final String category;
  final String note;
  final DateTime date;
  final DateTime createdAt;

  const Transaction({
    required this.id,
    required this.type,
    required this.amount,
    required this.category,
    required this.note,
    required this.date,
    required this.createdAt,
  });

  @override
  List<Object?> get props =>
      [id, type, amount, category, note, date, createdAt];

  Transaction copyWith({
    String? id,
    TransactionType? type,
    double? amount,
    String? category,
    String? note,
    DateTime? date,
    DateTime? createdAt,
  }) {
    return Transaction(
      id: id ?? this.id,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      note: note ?? this.note,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

enum TransactionType {
  income,
  expense,
}
