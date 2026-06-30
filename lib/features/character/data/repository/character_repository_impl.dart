import 'package:solo_lifeeling/features/character/data/datasource/character_local_datasource.dart';
import 'package:solo_lifeeling/features/character/domain/entities/character.dart';
import 'package:solo_lifeeling/features/character/domain/repositories/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterLocalDatasource _datasource;

  CharacterRepositoryImpl(this._datasource);

  @override
  Future<Character?> getCharacter() async {
    final dto = await _datasource.getCharacter();
    return dto?.toDomain();
  }

  @override
  Future<void> addXp(int xp) async {
    if (xp > 0) {
      await _datasource.updateXp(xp);
    }
  }

  @override
  Future<void> updateAvatar(String avatarPath) async {
    await _datasource.updateAvatar(avatarPath);
  }
}
