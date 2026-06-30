enum QuestStatus {
  pending('Pending'),
  active('Active'),
  completed('Completed'),
  expired('Expired');

  final String label;
  const QuestStatus(this.label);
}
