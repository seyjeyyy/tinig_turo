import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../services/mock_data_service.dart';
import 'learn_screen.dart';
import 'record_screen.dart';
import 'progress_screen.dart';
import 'awards_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => MainShellState();
}

class MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  final MockDataService _dataService = MockDataService();

  void navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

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
              AppColors.skyBlue,
              AppColors.softSkyBlue,
              AppColors.softLavender,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ─── Top Global Header ──────────────────────────────
              _buildTopHeader(),
              // ─── Screen Content ─────────────────────────────────
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _buildCurrentScreen(),
                ),
              ),
              // ─── Bottom Navigation Bar ──────────────────────────
              _buildBottomNav(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_currentIndex) {
      case 0:
        return LearnScreen(
          key: const ValueKey('learn'),
          dataService: _dataService,
          onNavigateToRecord: () => navigateToTab(1),
        );
      case 1:
        return RecordScreen(
          key: const ValueKey('record'),
          dataService: _dataService,
          onNavigateToFeedback: () => navigateToTab(2),
        );
      case 2:
        return ProgressScreen(
          key: const ValueKey('progress'),
          dataService: _dataService,
        );
      case 3:
        return AwardsScreen(
          key: const ValueKey('awards'),
          dataService: _dataService,
        );
      default:
        return LearnScreen(
          key: const ValueKey('learn'),
          dataService: _dataService,
          onNavigateToRecord: () => navigateToTab(1),
        );
    }
  }

  Widget _buildTopHeader() {
    final user = _dataService.userProfile;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.glassWhite,
        border: Border(
          bottom: BorderSide(
            color: AppColors.glassBorder,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.softYellow,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: AppColors.gold,
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                user.avatarEmoji,
                style: const TextStyle(fontSize: 24),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Name & Level
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                user.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Level ${user.level}: ${user.levelTitle}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryPurple,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          // Points
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.softYellow.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.gold.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.monetization_on,
                  color: AppColors.gold,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  '${user.points} pts',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Stars
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.softLavender.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.primaryPurple.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.star,
                  color: AppColors.gold,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  '${user.totalStars}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    const tabs = [
      _NavItem(icon: Icons.school, label: 'Learn', index: 0),
      _NavItem(icon: Icons.mic, label: 'Record', index: 1),
      _NavItem(icon: Icons.trending_up, label: 'Progress', index: 2),
      _NavItem(icon: Icons.emoji_events, label: 'Awards', index: 3),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.glassWhite,
        border: Border(
          top: BorderSide(
            color: AppColors.glassBorder,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: tabs.map((tab) {
          final isActive = _currentIndex == tab.index;
          return GestureDetector(
            onTap: () => navigateToTab(tab.index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.primaryBlue.withValues(alpha: 0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    tab.icon,
                    color: isActive
                        ? AppColors.primaryBlue
                        : AppColors.textMedium,
                    size: 22,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    tab.label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight:
                          isActive ? FontWeight.bold : FontWeight.w500,
                      color: isActive
                          ? AppColors.primaryBlue
                          : AppColors.textMedium,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final int index;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
  });
}