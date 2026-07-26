class ReadingSession {
  final String id;
  final String storyId;
  final String storyTitle;
  final DateTime date;
  final double accuracy;
  final double readingSpeed;
  final double confidence;
  final int wordsPerMinute;
  final int totalWords;
  final int correctWords;
  final int starsEarned;
  final int pointsEarned;

  const ReadingSession({
    required this.id,
    required this.storyId,
    required this.storyTitle,
    required this.date,
    required this.accuracy,
    required this.readingSpeed,
    required this.confidence,
    required this.wordsPerMinute,
    required this.totalWords,
    required this.correctWords,
    required this.starsEarned,
    required this.pointsEarned,
  });
}