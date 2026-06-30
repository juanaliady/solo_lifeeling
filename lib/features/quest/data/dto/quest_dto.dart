import 'package:solo_lifeeling/features/quest/domain/entities/quest.dart';
import 'package:solo_lifeeling/shared/enums/quest_category.dart';

class QuestDto {
  final int? id;
  final String name;
  final String? description;
  final String category;
  final int xp;
  final String? reward;
  final String startDate;
  final String? endDate;
  final String status;
  final String? createdAt;
  final String? updatedAt;

  QuestDto({
    this.id,
    required this.name,
    this.description,
    required this.category,
    required this.xp,
    this.reward,
    required this.startDate,
    this.endDate,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory QuestDto.fromMap(Map<String, dynamic> map) {
    return QuestDto(
      id: map['id'] as int?,
      name: map['name'] as String,
      description: map['description'] as String?,
      category: map['category'] as String,
      xp: map['xp'] as int,
      reward: map['reward'] as String?,
      startDate: map['start_date'] as String,
      endDate: map['end_date'] as String?,
      status: map['status'] as String,
      createdAt: map['created_at'] as String?,
      updatedAt: map['updated_at'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      'category': category,
      'xp': xp,
      'reward': reward,
      'start_date': startDate,
      'end_date': endDate,
      'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    };
  }

  factory QuestDto.fromDomain(Quest quest) {
    return QuestDto(
      id: quest.id,
      name: quest.name,
      description: quest.description,
      category: quest.category.name,
      xp: quest.xp,
      reward: quest.reward,
      startDate: quest.startDate.toIso8601String(),
      endDate: quest.endDate?.toIso8601String(),
      status: quest.isCompleted ? 'completed' : 'pending',
    );
  }

  Quest toDomain() {
    return Quest(
      id: id,
      name: name,
      description: description,
      category: QuestCategory.fromString(category),
      xp: xp,
      reward: reward,
      startDate: DateTime.parse(startDate),
      endDate: endDate != null ? DateTime.parse(endDate!) : null,
      isCompleted: status == 'completed',
    );
  }
}
