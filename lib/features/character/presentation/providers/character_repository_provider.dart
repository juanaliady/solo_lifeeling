import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:solo_lifeeling/core/database/database_provider.dart';
import 'package:solo_lifeeling/features/character/data/datasource/character_local_datasource.dart';
import 'package:solo_lifeeling/features/character/data/repository/character_repository_impl.dart';
import 'package:solo_lifeeling/features/character/domain/repositories/character_repository.dart';

part 'character_repository_provider.g.dart';

@riverpod
Future<CharacterRepository> characterRepository(CharacterRepositoryRef ref) async {
  final db = await ref.watch(databaseProvider.future);
  final datasource = CharacterLocalDatasource(db);
  return CharacterRepositoryImpl(datasource);
}
