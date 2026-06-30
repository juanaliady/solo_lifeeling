import 'package:flutter/material.dart';
import 'package:solo_lifeeling/shared/enums/quest_status.dart';

class StatusBadge extends StatelessWidget {
  final QuestStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor = Colors.white;

    switch (status) {
      case QuestStatus.pending:
        backgroundColor = Colors.grey.shade700;
        break;
      case QuestStatus.active:
        backgroundColor = Colors.blue.shade700;
        break;
      case QuestStatus.completed:
        backgroundColor = Colors.green.shade700;
        break;
      case QuestStatus.expired:
        backgroundColor = Colors.red.shade700;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
