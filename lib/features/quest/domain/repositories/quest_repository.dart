import 'package:solo_lifeeling/features/quest/domain/entities/quest.dart';

abstract class QuestRepository {
  Future<List<Quest>> getQuests();
  Future<Quest?> getQuestById(int id);
  Future<int> createQuest(Quest quest);
  Future<int> updateQuest(Quest quest);
  Future<int> deleteQuest(int id);
  Future<void> completeQuest(int id);
}
