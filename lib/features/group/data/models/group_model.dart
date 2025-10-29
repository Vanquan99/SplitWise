import '../../domain/entities/group.dart';

class MemberModel extends Member {
  const MemberModel({
    required super.id,
    required super.name,
    required super.isYou,
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      id: json['id'] as String,
      name: json['name'] as String,
      isYou: json['isYou'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'isYou': isYou,
    };
  }

  factory MemberModel.fromEntity(Member member) {
    return MemberModel(
      id: member.id,
      name: member.name,
      isYou: member.isYou,
    );
  }

  Member toEntity() {
    return Member(
      id: id,
      name: name,
      isYou: isYou,
    );
  }
}

class GroupModel extends Group {
  const GroupModel({
    required super.id,
    required super.name,
    required super.totalAmount,
    required super.members,
    required super.isSettled,
    required super.createdAt,
  });

  factory GroupModel.fromJson(Map<String, dynamic> json) {
    return GroupModel(
      id: json['id'] as String,
      name: json['name'] as String,
      totalAmount: (json['totalAmount'] as num).toDouble(),
      members: (json['members'] as List)
          .map((m) => MemberModel.fromJson(m as Map<String, dynamic>))
          .toList(),
      isSettled: json['isSettled'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'totalAmount': totalAmount,
      'members':
          members.map((m) => MemberModel.fromEntity(m).toJson()).toList(),
      'isSettled': isSettled,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory GroupModel.fromEntity(Group group) {
    return GroupModel(
      id: group.id,
      name: group.name,
      totalAmount: group.totalAmount,
      members: group.members,
      isSettled: group.isSettled,
      createdAt: group.createdAt,
    );
  }

  Group toEntity() {
    return Group(
      id: id,
      name: name,
      totalAmount: totalAmount,
      members: members,
      isSettled: isSettled,
      createdAt: createdAt,
    );
  }
}
