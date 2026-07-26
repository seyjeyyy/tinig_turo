import '../models/story.dart';
import '../models/user_profile.dart';
import '../models/badge.dart';
import '../models/reading_session.dart';
import '../models/level_info.dart';

class MockDataService {
  // Singleton
  static final MockDataService _instance = MockDataService._internal();
  factory MockDataService() => _instance;
  MockDataService._internal();

  // ─── User Profile ───────────────────────────────────────────────
  UserProfile _userProfile = const UserProfile(
    id: 'user_01',
    name: 'Little Reader',
    avatarEmoji: '🐱',
    level: 3,
    levelTitle: 'Word Explorer',
    points: 1250,
    totalStars: 24,
    modulesCompleted: 6,
  );

  UserProfile get userProfile => _userProfile;

  void addPoints(int points) {
    _userProfile = _userProfile.copyWith(
      points: _userProfile.points + points,
    );
  }

  // ─── Stories ────────────────────────────────────────────────────
  static const List<Story> stories = [
    Story(
      id: 'story_01',
      title: 'The Brave Little Squirrel',
      gradeLevel: 'Grade 3',
      content:
          'Sammy was a small squirrel with a very big, bushy tail. '
          'He lived in a tall oak tree at the edge of a green forest. '
          'Every morning, Sammy would wake up early and gather nuts for breakfast. '
          'One day, he saw a big, dark storm cloud coming toward the forest. '
          'The wind began to blow, and the trees started to sway. '
          'Sammy knew he had to be brave. He climbed down from his tree '
          'and helped his animal friends find shelter. '
          'He guided the baby rabbits to a hollow log. '
          'He showed the little birds to a cozy nest under the porch. '
          'When the storm passed, all the animals thanked Sammy. '
          'They said, "You are the bravest squirrel in the forest!" '
          'Sammy smiled and felt proud. He learned that being brave '
          'means helping others, even when you feel scared.',
      audioGuidePath: 'assets/audio/guide_squirrel.mp3',
    ),
    Story(
      id: 'story_02',
      title: 'The Magic Paintbrush',
      gradeLevel: 'Grade 3',
      content:
          'Lily found a magic paintbrush in her grandmother\'s attic. '
          'When she painted with it, her drawings came to life! '
          'She painted a yellow butterfly, and it flew off the paper. '
          'She painted a red flower, and it bloomed right before her eyes. '
          'Lily was so excited. She wanted to paint everything. '
          'But then she learned an important lesson. '
          'The magic only worked when she painted with love and care. '
          'When she rushed, the paintings came out messy. '
          'So Lily took her time and painted beautiful things '
          'that made everyone smile.',
      audioGuidePath: 'assets/audio/guide_paintbrush.mp3',
    ),
    Story(
      id: 'story_03',
      title: 'The Friendly Dolphin',
      gradeLevel: 'Grade 2',
      content:
          'In the deep blue ocean lived a friendly dolphin named Dolly. '
          'Dolly loved to play with all the sea creatures. '
          'She would splash with the seals and race with the turtles. '
          'One day, Dolly found a little fish that was lost. '
          'The fish was scared and did not know how to get home. '
          'Dolly said, "Do not worry, I will help you!" '
          'She asked the starfish for directions. '
          'She asked the seahorse which way to go. '
          'Finally, Dolly found the little fish\'s family. '
          'The fish family was so happy and thanked Dolly. '
          'Dolly learned that helping a friend is the best adventure of all.',
      audioGuidePath: 'assets/audio/guide_dolphin.mp3',
    ),
  ];

  Story get currentStory => stories[0];

  // ─── Levels / Journey ───────────────────────────────────────────
  static const List<LevelInfo> levels = [
    LevelInfo(
      level: 1,
      title: 'Beginning Reader',
      description: 'Learn your first letters and sounds',
      pointsRequired: 0,
      isUnlocked: true,
      isCompleted: true,
    ),
    LevelInfo(
      level: 2,
      title: 'Syllable Star',
      description: 'Put sounds together to make words',
      pointsRequired: 200,
      isUnlocked: true,
      isCompleted: true,
    ),
    LevelInfo(
      level: 3,
      title: 'Word Explorer',
      description: 'Read simple words and short sentences',
      pointsRequired: 500,
      isUnlocked: true,
      isCompleted: true,
    ),
    LevelInfo(
      level: 4,
      title: 'Sentence Master',
      description: 'Read full sentences with confidence',
      pointsRequired: 1000,
      isUnlocked: true,
      isCompleted: false,
    ),
    LevelInfo(
      level: 5,
      title: 'Story Adventurer',
      description: 'Read short stories on your own',
      pointsRequired: 2000,
      isUnlocked: false,
      isCompleted: false,
    ),
    LevelInfo(
      level: 6,
      title: 'Fluent Reader',
      description: 'Read aloud with speed and expression',
      pointsRequired: 3500,
      isUnlocked: false,
      isCompleted: false,
    ),
  ];

  // ─── Badges / Awards ────────────────────────────────────────────
  static const List<Badge> badges = [
    Badge(
      id: 'badge_01',
      name: 'First Steps',
      description: 'Complete your first reading session',
      iconEmoji: '👣',
      isUnlocked: true,
      unlockedDate: 'July 20, 2026',
    ),
    Badge(
      id: 'badge_02',
      name: 'Early Bird Reader',
      description: 'Read 5 stories in one week',
      iconEmoji: '🐦',
      isUnlocked: true,
      unlockedDate: 'July 22, 2026',
    ),
    Badge(
      id: 'badge_03',
      name: 'Pacing Master',
      description: 'Achieve 90% reading speed',
      iconEmoji: '🏃',
      isUnlocked: true,
      unlockedDate: 'July 24, 2026',
    ),
    Badge(
      id: 'badge_04',
      name: 'Accuracy Ace',
      description: 'Score 95% accuracy on a story',
      iconEmoji: '🎯',
      isUnlocked: false,
    ),
    Badge(
      id: 'badge_05',
      name: 'Star Collector',
      description: 'Earn 50 stars total',
      iconEmoji: '⭐',
      isUnlocked: false,
    ),
    Badge(
      id: 'badge_06',
      name: 'Level 5 Achiever',
      description: 'Reach Level 5: Story Adventurer',
      iconEmoji: '🏆',
      isUnlocked: false,
    ),
    Badge(
      id: 'badge_07',
      name: 'Perfect Score',
      description: 'Get 100% on any story reading',
      iconEmoji: '💎',
      isUnlocked: false,
    ),
    Badge(
      id: 'badge_08',
      name: 'Dedicated Reader',
      description: 'Complete 20 reading sessions',
      iconEmoji: '📚',
      isUnlocked: false,
    ),
  ];

  // ─── Reading Sessions (History) ─────────────────────────────────
  // Note: DateTime constructors can't be const, so this is a static getter
  static List<ReadingSession> get readingHistory => [
    ReadingSession(
      id: 'session_01',
      storyId: 'story_01',
      storyTitle: 'The Brave Little Squirrel',
      date: DateTime(2026, 7, 25),
      accuracy: 0.85,
      readingSpeed: 0.72,
      confidence: 0.80,
      wordsPerMinute: 45,
      totalWords: 120,
      correctWords: 102,
      starsEarned: 3,
      pointsEarned: 150,
    ),
    ReadingSession(
      id: 'session_02',
      storyId: 'story_02',
      storyTitle: 'The Magic Paintbrush',
      date: DateTime(2026, 7, 24),
      accuracy: 0.92,
      readingSpeed: 0.78,
      confidence: 0.88,
      wordsPerMinute: 52,
      totalWords: 98,
      correctWords: 90,
      starsEarned: 4,
      pointsEarned: 200,
    ),
    ReadingSession(
      id: 'session_03',
      storyId: 'story_01',
      storyTitle: 'The Brave Little Squirrel',
      date: DateTime(2026, 7, 23),
      accuracy: 0.78,
      readingSpeed: 0.65,
      confidence: 0.72,
      wordsPerMinute: 38,
      totalWords: 120,
      correctWords: 94,
      starsEarned: 2,
      pointsEarned: 100,
    ),
    ReadingSession(
      id: 'session_04',
      storyId: 'story_03',
      storyTitle: 'The Friendly Dolphin',
      date: DateTime(2026, 7, 22),
      accuracy: 0.88,
      readingSpeed: 0.82,
      confidence: 0.85,
      wordsPerMinute: 55,
      totalWords: 110,
      correctWords: 97,
      starsEarned: 3,
      pointsEarned: 175,
    ),
  ];

  // ─── Simulated Feedback Calculation ─────────────────────────────
  Map<String, dynamic> calculateFeedback({
    required int totalWords,
    required int correctWords,
    required int durationSeconds,
  }) {
    final accuracy = totalWords > 0 ? correctWords / totalWords : 0.0;
    final wordsPerMinute = durationSeconds > 0
        ? (totalWords / durationSeconds * 60).round()
        : 0;
    final readingSpeed = (wordsPerMinute / 80.0).clamp(0.0, 1.0);
    final confidence = ((accuracy * 0.6) + (readingSpeed * 0.4)).clamp(0.0, 1.0);

    return {
      'accuracy': accuracy,
      'wordsPerMinute': wordsPerMinute,
      'readingSpeed': readingSpeed,
      'confidence': confidence,
      'totalWords': totalWords,
      'correctWords': correctWords,
    };
  }

  // Simulate a new reading session result
  ReadingSession simulateNewSession({
    required String storyId,
    required String storyTitle,
    double baseAccuracy = 0.82,
  }) {
    final totalWords = 120;
    final correctWords = (totalWords * baseAccuracy).round();
    final wpm = 48;
    final accuracy = correctWords / totalWords;
    final readingSpeed = (wpm / 80.0).clamp(0.0, 1.0);
    final confidence = ((accuracy * 0.6) + (readingSpeed * 0.4)).clamp(0.0, 1.0);
    final stars = accuracy >= 0.9 ? 4 : accuracy >= 0.8 ? 3 : accuracy >= 0.7 ? 2 : 1;
    final points = (accuracy * 200).round();

    return ReadingSession(
      id: 'session_${DateTime.now().millisecondsSinceEpoch}',
      storyId: storyId,
      storyTitle: storyTitle,
      date: DateTime.now(),
      accuracy: accuracy,
      readingSpeed: readingSpeed,
      confidence: confidence,
      wordsPerMinute: wpm,
      totalWords: totalWords,
      correctWords: correctWords,
      starsEarned: stars,
      pointsEarned: points,
    );
  }
}