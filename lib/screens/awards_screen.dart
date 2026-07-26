import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/glass_card.dart';
import '../services/mock_data_service.dart';

class AwardsScreen extends StatelessWidget {
  final MockDataService dataService;

  const AwardsScreen({super.key, required this.dataService});

  @override
  Widget build(BuildContext context) {
    final badges = MockDataService.badges;
    final unlockedCount = badges.where((b) => b.isUnlocked).length;
    final totalCount = badges.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        children: [
          // ─── Header Stats ───────────────────────────────────────
          GlassCard(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem(
                  emoji: '🏆',
                  value: '$unlockedCount / $totalCount',
                  label: 'Badges Earned',
                ),
                Container(
                  height: 40,
                  width: 1,
                  color: AppColors.glassBorder,
                ),
                _buildStatItem(
                  emoji: '⭐',
                  value: '${dataService.userProfile.totalStars}',
                  label: 'Total Stars',
                ),
                Container(
                  height: 40,
                  width: 1,
                  color: AppColors.glassBorder,
                ),
                _buildStatItem(
                  emoji: '📚',
                  value: '${MockDataService.readingHistory.length}',
                  label: 'Sessions Done',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ─── Badges Grid ────────────────────────────────────────
          const Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 4, bottom: 8),
              child: Text(
                '🎖️ Your Badges',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.85,
            ),
            itemCount: badges.length,
            itemBuilder: (context, index) {
              return _BadgeCard(badge: badges[index]);
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String emoji,
    required String value,
    required String label,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(emoji, style: const TextStyle(fontSize: 28)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textMedium,
          ),
        ),
      ],
    );
  }
}

class _BadgeCard extends StatelessWidget {
  final dynamic badge;

  const _BadgeCard({required this.badge});

  @override
  Widget build(BuildContext context) {
    final isUnlocked = badge.isUnlocked;

    return GlassCard(
      padding: const EdgeInsets.all(12),
      borderColor: isUnlocked
          ? AppColors.gold.withValues(alpha: 0.5)
          : AppColors.textMedium.withValues(alpha: 0.2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Badge icon
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isUnlocked
                  ? AppColors.softYellow.withValues(alpha: 0.6)
                  : AppColors.glassLight,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: isUnlocked
                    ? AppColors.gold
                    : AppColors.textMedium.withValues(alpha: 0.3),
                width: 2,
              ),
            ),
            child: Center(
              child: isUnlocked
                  ? Text(
                      badge.iconEmoji,
                      style: const TextStyle(fontSize: 28),
                    )
                  : const Icon(
                      Icons.lock,
                      color: AppColors.textMedium,
                      size: 24,
                    ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            badge.name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isUnlocked ? AppColors.textDark : AppColors.textMedium,
            ),
          ),
          if (isUnlocked && badge.unlockedDate != null) ...[
            const SizedBox(height: 2),
            Text(
              badge.unlockedDate,
              style: const TextStyle(
                fontSize: 9,
                color: AppColors.textMedium,
              ),
            ),
          ],
          if (!isUnlocked) ...[
            const SizedBox(height: 2),
            Text(
              badge.description,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 9,
                color: AppColors.textMedium,
              ),
            ),
          ],
        ],
      ),
    );
  }
}