import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:solo_lifeeling/core/database/database_provider.dart';
import 'package:solo_lifeeling/features/quest/data/datasource/quest_local_datasource.dart';
import 'package:solo_lifeeling/features/quest/data/repository/quest_repository_impl.dart';
import 'package:solo_lifeeling/features/quest/domain/repositories/quest_repository.dart';

part 'quest_repository_provider.g.dart';

@riverpod
Future<QuestRepository> questRepository(QuestRepositoryRef ref) async {
  final db = await ref.watch(databaseProvider.future);
  final datasource = QuestLocalDatasource(db);
  return QuestRepositoryImpl(datasource);
}
