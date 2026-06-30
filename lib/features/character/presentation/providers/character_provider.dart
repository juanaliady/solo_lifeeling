import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:solo_lifeeling/features/character/domain/entities/character.dart';
import 'package:solo_lifeeling/features/character/presentation/providers/character_repository_provider.dart';

part 'character_provider.g.dart';

@riverpod
class CharacterProfile extends _$CharacterProfile {
  @override
  Future<Character?> build() async {
    final repository = await ref.watch(characterRepositoryProvider.future);
    return repository.getCharacter();
  }

  Future<void> addXp(int xp) async {
    final repository = await ref.read(characterRepositoryProvider.future);
    await repository.addXp(xp);
    ref.invalidateSelf();
  }
}
