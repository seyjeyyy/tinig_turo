import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/glass_card.dart';
import '../widgets/progress_ring.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Static values for demonstration
    const double accuracy = 0.85;
    const double readingSpeed = 0.72;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.softGreen,
              AppColors.skyBlue,
              AppColors.softLavender,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 1),
              // Encouraging message
              const GlassCard(
                width: 400,
                child: Column(
                  children: [
                    Text(
                      '🌟 Amazing Job! 🌟',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryGreen,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Your reading is getting smoother!',
                      style: TextStyle(
                        fontSize: 18,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Keep up the great work!',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textMedium,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 1),
              // Progress rings row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Accuracy ring
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ProgressRing(
                        progress: accuracy,
                        size: 130,
                        strokeWidth: 12,
                        progressColor: AppColors.primaryGreen,
                        child: Text(
                          '${(accuracy * 100).toInt()}%',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Accuracy',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 40),
                  // Reading Speed ring
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ProgressRing(
                        progress: readingSpeed,
                        size: 130,
                        strokeWidth: 12,
                        progressColor: AppColors.primaryBlue,
                        child: Text(
                          '${(readingSpeed * 100).toInt()}%',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Reading Speed',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(flex: 1),
              // Words done well section
              const GlassCard(
                width: 400,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '✨ Words You Read Well:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryGreen,
                      ),
                    ),
                    SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _WordChip(text: 'sun', emoji: '☀️'),
                        _WordChip(text: 'bird', emoji: '🐦'),
                        _WordChip(text: 'happy', emoji: '😊'),
                        _WordChip(text: 'flowers', emoji: '🌸'),
                        _WordChip(text: 'garden', emoji: '🌿'),
                        _WordChip(text: 'beautiful', emoji: '✨'),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 1),
              // Return to Dashboard button
              GestureDetector(
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                    (route) => false,
                  );
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.5,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.primaryGreen,
                        AppColors.primaryBlue,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryGreen.withValues(alpha: 0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.home, color: Colors.white, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Back to Home',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}

class _WordChip extends StatelessWidget {
  final String text;
  final String emoji;

  const _WordChip({
    required this.text,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.softGreen.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primaryGreen.withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        '$emoji $text',
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.textDark,
        ),
      ),
    );
  }
}