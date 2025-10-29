import 'package:equatable/equatable.dart';

class Group extends Equatable {
  final String id;
  final String name;
  final double totalAmount;
  final List<Member> members;
  final bool isSettled;
  final DateTime createdAt;

  const Group({
    required this.id,
    required this.name,
    required this.totalAmount,
    required this.members,
    required this.isSettled,
    required this.createdAt,
  });

  double get sharePerPerson =>
      members.isNotEmpty ? totalAmount / members.length : 0;

  double get yourShare => sharePerPerson;

  @override
  List<Object?> get props =>
      [id, name, totalAmount, members, isSettled, createdAt];

  Group copyWith({
    String? id,
    String? name,
    double? totalAmount,
    List<Member>? members,
    bool? isSettled,
    DateTime? createdAt,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      totalAmount: totalAmount ?? this.totalAmount,
      members: members ?? this.members,
      isSettled: isSettled ?? this.isSettled,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class Member extends Equatable {
  final String id;
  final String name;
  final bool isYou;

  const Member({
    required this.id,
    required this.name,
    this.isYou = false,
  });

  @override
  List<Object?> get props => [id, name, isYou];

  Member copyWith({
    String? id,
    String? name,
    bool? isYou,
  }) {
    return Member(
      id: id ?? this.id,
      name: name ?? this.name,
      isYou: isYou ?? this.isYou,
    );
  }
}
