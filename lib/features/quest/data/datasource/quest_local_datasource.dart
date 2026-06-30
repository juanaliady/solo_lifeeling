import 'package:sqflite/sqflite.dart';
import 'package:solo_lifeeling/features/quest/data/dto/quest_dto.dart';

class QuestLocalDatasource {
  final Database db;

  QuestLocalDatasource(this.db);

  Future<int> insert(QuestDto quest) async {
    final map = quest.toMap();
    final now = DateTime.now().toIso8601String();
    map['created_at'] = now;
    map['updated_at'] = now;
    
    return await db.insert('quests', map);
  }

  Future<int> update(QuestDto quest) async {
    final map = quest.toMap();
    final now = DateTime.now().toIso8601String();
    map['updated_at'] = now;

    return await db.update(
      'quests',
      map,
      where: 'id = ?',
      whereArgs: [quest.id],
    );
  }

  Future<int> delete(int id) async {
    return await db.delete(
      'quests',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<QuestDto?> getById(int id) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'quests',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return QuestDto.fromMap(maps.first);
    }
    return null;
  }

  Future<List<QuestDto>> getAll() async {
    final List<Map<String, dynamic>> maps = await db.query(
      'quests',
      orderBy: 'start_date ASC',
    );

    return List.generate(maps.length, (i) {
      return QuestDto.fromMap(maps[i]);
    });
  }

  Future<void> markCompleted(int id) async {
    final now = DateTime.now().toIso8601String();
    await db.update(
      'quests',
      {
        'status': 'completed',
        'updated_at': now,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
