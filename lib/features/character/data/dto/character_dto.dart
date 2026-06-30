import 'package:solo_lifeeling/features/character/domain/entities/character.dart';

class CharacterDto {
  final int id;
  final String name;
  final String? avatar;
  final int currentXp;

  CharacterDto({
    required this.id,
    required this.name,
    this.avatar,
    required this.currentXp,
  });

  factory CharacterDto.fromMap(Map<String, dynamic> map) {
    return CharacterDto(
      id: map['id'] as int,
      name: map['name'] as String,
      avatar: map['avatar'] as String?,
      currentXp: map['current_xp'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'avatar': avatar,
      'current_xp': currentXp,
    };
  }

  factory CharacterDto.fromDomain(Character character) {
    return CharacterDto(
      id: character.id,
      name: character.name,
      avatar: character.avatar,
      currentXp: character.currentXp,
    );
  }

  Character toDomain() {
    return Character(
      id: id,
      name: name,
      avatar: avatar,
      currentXp: currentXp,
    );
  }
}
