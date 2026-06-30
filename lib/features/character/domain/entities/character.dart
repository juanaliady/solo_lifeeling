class Character {
  final int id;
  final String name;
  final String? avatar;
  final int currentXp;

  Character({
    required this.id,
    required this.name,
    this.avatar,
    required this.currentXp,
  });

  int get level => (currentXp / 100).floor() + 1;

  int get xpForNextLevel => level * 100;
  
  int get currentLevelXp => currentXp % 100;

  Character copyWith({
    int? id,
    String? name,
    String? avatar,
    int? currentXp,
  }) {
    return Character(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      currentXp: currentXp ?? this.currentXp,
    );
  }
}
