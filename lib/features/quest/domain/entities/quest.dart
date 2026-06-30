import 'package:solo_lifeeling/shared/enums/quest_category.dart';
import 'package:solo_lifeeling/shared/enums/quest_status.dart';

class Quest {
  final int? id;
  final String name;
  final String? description;
  final QuestCategory category;
  final int xp;
  final String? reward;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCompleted;

  Quest({
    this.id,
    required this.name,
    this.description,
    required this.category,
    this.xp = 0,
    this.reward,
    required this.startDate,
    this.endDate,
    this.isCompleted = false,
  });

  QuestStatus get computedStatus {
    if (isCompleted) {
      return QuestStatus.completed;
    }
    
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    
    if (start.isAfter(todayDate)) {
      return QuestStatus.pending;
    }
    
    if (endDate != null) {
      final end = DateTime(endDate!.year, endDate!.month, endDate!.day);
      if (end.isBefore(todayDate)) {
        return QuestStatus.expired;
      }
    }
    
    return QuestStatus.active;
  }

  Quest copyWith({
    int? id,
    String? name,
    String? description,
    QuestCategory? category,
    int? xp,
    String? reward,
    DateTime? startDate,
    DateTime? endDate,
    bool? isCompleted,
  }) {
    return Quest(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      xp: xp ?? this.xp,
      reward: reward ?? this.reward,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
