class LevelInfo {
  final int level;
  final String title;
  final String description;
  final int pointsRequired;
  final bool isUnlocked;
  final bool isCompleted;

  const LevelInfo({
    required this.level,
    required this.title,
    required this.description,
    required this.pointsRequired,
    this.isUnlocked = false,
    this.isCompleted = false,
  });
}