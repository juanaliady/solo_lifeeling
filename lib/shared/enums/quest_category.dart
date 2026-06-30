enum QuestCategory {
  work('Work'),
  knowledge('Knowledge'),
  health('Health'),
  social('Social');

  final String label;
  const QuestCategory(this.label);

  static QuestCategory fromString(String value) {
    return QuestCategory.values.firstWhere(
      (e) => e.name == value || e.label == value,
      orElse: () => QuestCategory.work,
    );
  }
}
