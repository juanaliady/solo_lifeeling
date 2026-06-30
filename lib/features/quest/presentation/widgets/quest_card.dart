import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:solo_lifeeling/features/quest/domain/entities/quest.dart';
import 'package:solo_lifeeling/shared/enums/quest_status.dart';
import 'package:solo_lifeeling/shared/widgets/status_badge.dart';

class QuestCard extends StatelessWidget {
  final Quest quest;
  final VoidCallback onTap;
  final VoidCallback? onComplete;

  const QuestCard({
    super.key,
    required this.quest,
    required this.onTap,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final status = quest.computedStatus;
    final isCompletable = status == QuestStatus.active || status == QuestStatus.pending;
    final dateFormat = DateFormat('yyyy-MM-dd');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      quest.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  StatusBadge(status: status),
                ],
              ),
              const SizedBox(height: 8),
              Text('Category: ${quest.category.label}'),
              Text('XP: +${quest.xp}'),
              if (quest.endDate != null) 
                Text('Due: ${dateFormat.format(quest.endDate!)}'),
              const SizedBox(height: 16),
              if (isCompletable && onComplete != null)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onComplete,
                    child: const Text('Complete'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
