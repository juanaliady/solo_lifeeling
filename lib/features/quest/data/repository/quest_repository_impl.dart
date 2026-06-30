import 'package:solo_lifeeling/features/quest/data/datasource/quest_local_datasource.dart';
import 'package:solo_lifeeling/features/quest/data/dto/quest_dto.dart';
import 'package:solo_lifeeling/features/quest/domain/entities/quest.dart';
import 'package:solo_lifeeling/features/quest/domain/repositories/quest_repository.dart';

class QuestRepositoryImpl implements QuestRepository {
  final QuestLocalDatasource _datasource;

  QuestRepositoryImpl(this._datasource);

  @override
  Future<List<Quest>> getQuests() async {
    final dtos = await _datasource.getAll();
    return dtos.map((dto) => dto.toDomain()).toList();
  }

  @override
  Future<Quest?> getQuestById(int id) async {
    final dto = await _datasource.getById(id);
    return dto?.toDomain();
  }

  @override
  Future<int> createQuest(Quest quest) async {
    final dto = QuestDto.fromDomain(quest);
    return await _datasource.insert(dto);
  }

  @override
  Future<int> updateQuest(Quest quest) async {
    final dto = QuestDto.fromDomain(quest);
    return await _datasource.update(dto);
  }

  @override
  Future<int> deleteQuest(int id) async {
    return await _datasource.delete(id);
  }

  @override
  Future<void> completeQuest(int id) async {
    await _datasource.markCompleted(id);
  }
}
