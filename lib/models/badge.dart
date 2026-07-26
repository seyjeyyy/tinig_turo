class Badge {
  final String id;
  final String name;
  final String description;
  final String iconEmoji;
  final bool isUnlocked;
  final String? unlockedDate;

  const Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.iconEmoji,
    this.isUnlocked = false,
    this.unlockedDate,
  });
}