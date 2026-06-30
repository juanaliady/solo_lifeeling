import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:solo_lifeeling/features/quest/domain/entities/quest.dart';
import 'package:solo_lifeeling/features/quest/presentation/providers/quest_repository_provider.dart';

part 'quest_list_provider.g.dart';

@riverpod
class QuestList extends _$QuestList {
  @override
  Future<List<Quest>> build() async {
    final repository = await ref.watch(questRepositoryProvider.future);
    return repository.getQuests();
  }

  Future<void> addQuest(Quest quest) async {
    final repository = await ref.watch(questRepositoryProvider.future);
    await repository.createQuest(quest);
    ref.invalidateSelf();
  }

  Future<void> updateQuest(Quest quest) async {
    final repository = await ref.watch(questRepositoryProvider.future);
    await repository.updateQuest(quest);
    ref.invalidateSelf();
  }

  Future<void> deleteQuest(int id) async {
    final repository = await ref.watch(questRepositoryProvider.future);
    await repository.deleteQuest(id);
    ref.invalidateSelf();
  }

  Future<void> completeQuest(int id) async {
    final repository = await ref.watch(questRepositoryProvider.future);
    await repository.completeQuest(id);
    ref.invalidateSelf();
    // Note: Character XP update will be handled in later modules.
  }
}

@riverpod
Future<Quest?> questDetail(QuestDetailRef ref, int id) async {
  final repository = await ref.watch(questRepositoryProvider.future);
  return repository.getQuestById(id);
}
