import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/glass_card.dart';
import '../services/mock_data_service.dart';

class LearnScreen extends StatelessWidget {
  final MockDataService dataService;
  final VoidCallback onNavigateToRecord;

  const LearnScreen({
    super.key,
    required this.dataService,
    required this.onNavigateToRecord,
  });

  @override
  Widget build(BuildContext context) {
    final user = dataService.userProfile;
    final story = dataService.currentStory;
    final levels = MockDataService.levels;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        children: [
          // ─── Welcome Greeting Card ──────────────────────────────
          GlassCard(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                const Text('👋', style: TextStyle(fontSize: 40)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, ${user.name}!',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Ready for today\'s reading adventure?',
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.textMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ─── Today's Quest Card ─────────────────────────────────
          GlassCard(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            borderColor: AppColors.primaryOrange.withValues(alpha: 0.3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.rocket_launch,
                      color: AppColors.primaryOrange,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "Today's Quest",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        story.gradeLevel,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  story.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${story.content.substring(0, 100)}...',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textMedium,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                // Progress bar
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: 0.35,
                          minHeight: 8,
                          backgroundColor:
                              AppColors.primaryOrange.withValues(alpha: 0.15),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.primaryOrange,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      '35%',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Continue Reading button
                GestureDetector(
                  onTap: onNavigateToRecord,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.primaryOrange,
                          AppColors.primaryPink,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryOrange
                              .withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.play_arrow,
                          color: Colors.white,
                          size: 22,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Continue Reading',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ─── Teacher Message Board ──────────────────────────────
          GlassCard(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            borderColor: AppColors.primaryGreen.withValues(alpha: 0.3),
            child: Row(
              children: [
                const Text('🍎', style: TextStyle(fontSize: 32)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Teacher\'s Message',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Great progress this week! Keep practicing '
                        'your reading aloud every day. You\'re doing '
                        'amazing! 🌟',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textMedium,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ─── My Journey (Level Timeline) ────────────────────────
          const Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 4, bottom: 8),
              child: Text(
                '🌟 My Journey',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 110,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: levels.length,
              separatorBuilder: (_, a) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final level = levels[index];
                return _LevelCard(level: level);
              },
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  final dynamic level;

  const _LevelCard({required this.level});

  @override
  Widget build(BuildContext context) {
    final isUnlocked = level.isUnlocked;
    final isCompleted = level.isCompleted;

    Color bgColor;
    Color borderColor;
    Widget icon;

    if (isCompleted) {
      bgColor = AppColors.softGreen.withValues(alpha: 0.4);
      borderColor = AppColors.primaryGreen;
      icon = const Icon(Icons.check_circle, color: AppColors.primaryGreen, size: 28);
    } else if (isUnlocked) {
      bgColor = AppColors.softYellow.withValues(alpha: 0.4);
      borderColor = AppColors.gold;
      icon = const Icon(Icons.lock_open, color: AppColors.gold, size: 28);
    } else {
      bgColor = AppColors.glassLight;
      borderColor = AppColors.textMedium.withValues(alpha: 0.3);
      icon = const Icon(Icons.lock, color: AppColors.textMedium, size: 28);
    }

    return Container(
      width: 130,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(height: 6),
          Text(
            'Level ${level.level}',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isUnlocked ? AppColors.textDark : AppColors.textMedium,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            level.title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: isUnlocked ? AppColors.textMedium : AppColors.textMedium.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}