import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:solo_lifeeling/features/character/presentation/widgets/character_header.dart';
import 'package:solo_lifeeling/features/quest/presentation/providers/quest_list_provider.dart';
import 'package:solo_lifeeling/features/quest/presentation/widgets/quest_card.dart';

class QuestListScreen extends ConsumerWidget {
  const QuestListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questsAsync = ref.watch(questListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Active Quests'),
      ),
      body: Column(
        children: [
          const CharacterHeader(),
          Expanded(
            child: questsAsync.when(
              data: (quests) {
                if (quests.isEmpty) {
                  return const Center(child: Text('No quests available.'));
                }
                return ListView.builder(
                  itemCount: quests.length,
                  itemBuilder: (context, index) {
              final quest = quests[index];
              return QuestCard(
                quest: quest,
                onTap: () {
                  context.push('/quests/form/${quest.id}');
                },
                onComplete: () {
                  ref.read(questListProvider.notifier).completeQuest(quest.id!);
                },
              );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(child: Text('Error: $err')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/quests/form');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
