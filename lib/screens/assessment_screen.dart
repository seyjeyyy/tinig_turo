import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/glass_card.dart';

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({super.key});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  bool _isRecording = false;

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
    });

    // Simulate recording completion and navigate to feedback
    if (_isRecording) {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          Navigator.pushReplacementNamed(context, '/feedback');
        }
      });
    }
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
              AppColors.softSkyBlue,
              AppColors.skyBlue,
              AppColors.softLavender,
            ],
          ),
        ),
        child: SafeArea(
          child: Row(
            children: [
              // Left Side - Reading Area
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GlassCard(
                    height: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.menu_book,
                              color: AppColors.primaryBlue,
                              size: 24,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Read Aloud',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24),
                        Expanded(
                          child: SingleChildScrollView(
                            child: const Text(
                              'The sun was shining bright in the sky. '
                              'A little bird sat on a tree branch and sang a happy song. '
                              'The flowers in the garden were red, yellow, and blue. '
                              'A gentle wind blew the leaves around. '
                              'It was a beautiful day to play outside!\n\n'
                              'Can you read this story out loud? '
                              'Press the microphone button and read along!',
                              style: TextStyle(
                                fontSize: 22,
                                height: 1.6,
                                color: AppColors.textDark,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Right Side - Action Area
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Press to Read!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 30),
                    // Microphone Button
                    GestureDetector(
                      onTap: _toggleRecording,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: _isRecording ? 160 : 140,
                        height: _isRecording ? 160 : 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isRecording
                              ? AppColors.error.withValues(alpha: 0.2)
                              : AppColors.glassWhite,
                          border: Border.all(
                            color: _isRecording
                                ? AppColors.error
                                : AppColors.primaryBlue,
                            width: 4,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _isRecording
                                  ? AppColors.error.withValues(alpha: 0.3)
                                  : AppColors.primaryBlue.withValues(alpha: 0.2),
                              blurRadius: _isRecording ? 30 : 15,
                              spreadRadius: _isRecording ? 5 : 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          _isRecording ? Icons.mic : Icons.mic_none,
                          size: 60,
                          color: _isRecording
                              ? AppColors.error
                              : AppColors.primaryBlue,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Recording status text
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        _isRecording ? '🎤 Listening...' : '🎤 Tap to Start',
                        key: ValueKey(_isRecording),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: _isRecording
                              ? AppColors.error
                              : AppColors.textMedium,
                        ),
                      ),
                    ),
                    if (_isRecording) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'Reading your story...',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textMedium,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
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