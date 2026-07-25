import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/glass_card.dart';

class GradebookScreen extends StatelessWidget {
  const GradebookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.softLavender,
              AppColors.softSkyBlue,
              AppColors.softGreen,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.textDark,
                        size: 24,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.emoji_events,
                      color: AppColors.gold,
                      size: 32,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'My Reading Journey',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Summary card
              const GlassCard(
                width: 500,
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _StatItem(
                      icon: Icons.book,
                      label: 'Modules',
                      value: '6',
                    ),
                    _StatItem(
                      icon: Icons.star,
                      label: 'Stars',
                      value: '24',
                    ),
                    _StatItem(
                      icon: Icons.trending_up,
                      label: 'Avg Score',
                      value: '85%',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Module list header
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Text(
                      'Completed Modules',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'View All →',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Module list
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: const [
                    _ModuleCard(
                      moduleName: 'Module 1: Basic Vowels',
                      icon: Icons.check_circle,
                      iconColor: AppColors.success,
                      date: 'July 20, 2026',
                      score: '92%',
                    ),
                    _ModuleCard(
                      moduleName: 'Module 2: Simple Words',
                      icon: Icons.check_circle,
                      iconColor: AppColors.success,
                      date: 'July 21, 2026',
                      score: '88%',
                    ),
                    _ModuleCard(
                      moduleName: 'Module 3: Short Sentences',
                      icon: Icons.check_circle,
                      iconColor: AppColors.success,
                      date: 'July 22, 2026',
                      score: '95%',
                    ),
                    _ModuleCard(
                      moduleName: 'Module 4: Story Reading',
                      icon: Icons.check_circle,
                      iconColor: AppColors.success,
                      date: 'July 23, 2026',
                      score: '78%',
                    ),
                    _ModuleCard(
                      moduleName: 'Module 5: Phonics Fun',
                      icon: Icons.check_circle,
                      iconColor: AppColors.success,
                      date: 'July 24, 2026',
                      score: '85%',
                    ),
                    _ModuleCard(
                      moduleName: 'Module 6: Reading Fluency',
                      icon: Icons.check_circle,
                      iconColor: AppColors.success,
                      date: 'July 25, 2026',
                      score: '90%',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.primaryBlue, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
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

class _ModuleCard extends StatelessWidget {
  final String moduleName;
  final IconData icon;
  final Color iconColor;
  final String date;
  final String score;

  const _ModuleCard({
    required this.moduleName,
    required this.icon,
    required this.iconColor,
    required this.date,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  moduleName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textMedium,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              score,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }
}