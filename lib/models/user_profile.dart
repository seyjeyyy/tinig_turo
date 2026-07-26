class UserProfile {
  final String id;
  final String name;
  final String avatarEmoji;
  final int level;
  final String levelTitle;
  final int points;
  final int totalStars;
  final int modulesCompleted;

  const UserProfile({
    required this.id,
    required this.name,
    this.avatarEmoji = '🐱',
    this.level = 1,
    this.levelTitle = 'Beginning Reader',
    this.points = 0,
    this.totalStars = 0,
    this.modulesCompleted = 0,
  });

  UserProfile copyWith({
    String? id,
    String? name,
    String? avatarEmoji,
    int? level,
    String? levelTitle,
    int? points,
    int? totalStars,
    int? modulesCompleted,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarEmoji: avatarEmoji ?? this.avatarEmoji,
      level: level ?? this.level,
      levelTitle: levelTitle ?? this.levelTitle,
      points: points ?? this.points,
      totalStars: totalStars ?? this.totalStars,
      modulesCompleted: modulesCompleted ?? this.modulesCompleted,
    );
  }
}