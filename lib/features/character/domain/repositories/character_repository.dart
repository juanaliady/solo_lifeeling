import 'package:solo_lifeeling/features/character/domain/entities/character.dart';

abstract class CharacterRepository {
  Future<Character?> getCharacter();
  Future<void> addXp(int xp);
  Future<void> updateAvatar(String avatarPath);
}
