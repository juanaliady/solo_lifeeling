import 'package:sqflite/sqflite.dart';
import 'package:solo_lifeeling/features/character/data/dto/character_dto.dart';

class CharacterLocalDatasource {
  final Database db;

  CharacterLocalDatasource(this.db);

  Future<CharacterDto?> getCharacter() async {
    final maps = await db.query(
      'character',
      where: 'id = ?',
      whereArgs: [1], // Single character always uses ID 1
    );

    if (maps.isNotEmpty) {
      return CharacterDto.fromMap(maps.first);
    }
    return null;
  }

  Future<void> updateXp(int addedXp) async {
    // Atomically increment current_xp
    await db.rawUpdate(
      'UPDATE character SET current_xp = current_xp + ? WHERE id = ?',
      [addedXp, 1]
    );
  }

  Future<void> updateAvatar(String avatarPath) async {
    await db.update(
      'character',
      {'avatar': avatarPath},
      where: 'id = ?',
      whereArgs: [1],
    );
  }
}
