import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/glass_card.dart';
import '../services/mock_data_service.dart';

class RecordScreen extends StatefulWidget {
  final MockDataService dataService;
  final VoidCallback onNavigateToFeedback;

  const RecordScreen({
    super.key,
    required this.dataService,
    required this.onNavigateToFeedback,
  });

  @override
  State<RecordScreen> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen>
    with SingleTickerProviderStateMixin {
  bool _isRecording = false;
  bool _isPlayingGuide = false;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  final List<double> _waveformHeights = [];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    for (int i = 0; i < 40; i++) {
      _waveformHeights.add(Random().nextDouble() * 0.3 + 0.1);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
    });

    if (_isRecording) {
      _simulateWaveform();
      Future.delayed(const Duration(seconds: 4), () {
        if (mounted && _isRecording) {
          setState(() {
            _isRecording = false;
          });
          widget.onNavigateToFeedback();
        }
      });
    }
  }

  void _simulateWaveform() {
    if (!_isRecording) return;
    setState(() {
      for (int i = 0; i < _waveformHeights.length; i++) {
        _waveformHeights[i] = (Random().nextDouble() * 0.7 + 0.3)
            .clamp(0.1, 1.0);
      }
    });
    Future.delayed(const Duration(milliseconds: 150), _simulateWaveform);
  }

  void _toggleAudioGuide() {
    setState(() {
      _isPlayingGuide = !_isPlayingGuide;
    });
    if (_isPlayingGuide) {
      Future.delayed(const Duration(seconds: 5), () {
        if (mounted) {
          setState(() {
            _isPlayingGuide = false;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final story = widget.dataService.currentStory;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // ─── Left Side - Reading Area ───────────────────────────
          Expanded(
            flex: 3,
            child: GlassCard(
              height: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.menu_book,
                        color: AppColors.primaryBlue,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          story.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: _toggleAudioGuide,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _isPlayingGuide
                                ? AppColors.primaryGreen.withValues(alpha: 0.2)
                                : AppColors.softLavender,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: _isPlayingGuide
                                  ? AppColors.primaryGreen
                                  : AppColors.primaryPurple.withValues(alpha: 0.3),
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _isPlayingGuide
                                    ? Icons.volume_up
                                    : Icons.headphones,
                                size: 18,
                                color: _isPlayingGuide
                                    ? AppColors.primaryGreen
                                    : AppColors.primaryPurple,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _isPlayingGuide
                                    ? 'Playing...'
                                    : 'Audio Guide',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _isPlayingGuide
                                      ? AppColors.primaryGreen
                                      : AppColors.primaryPurple,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Text(
                        story.content,
                        style: const TextStyle(
                          fontSize: 20,
                          height: 1.7,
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
          const SizedBox(width: 12),

          // ─── Right Side - Recording Controls ────────────────────
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    _isRecording
                        ? '🎤 Reading...'
                        : _isPlayingGuide
                            ? '🎧 Listen & Follow'
                            : 'Press to Read!',
                    key: ValueKey('${_isRecording}_$_isPlayingGuide'),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _isRecording
                          ? AppColors.error
                          : _isPlayingGuide
                              ? AppColors.primaryGreen
                              : AppColors.textDark,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _isRecording
                      ? 'Read the story aloud clearly'
                      : _isPlayingGuide
                          ? 'Follow along with the guide'
                          : 'Tap the mic and read aloud',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textMedium,
                  ),
                ),
                const SizedBox(height: 24),

                if (_isRecording) ...[
                  SizedBox(
                    height: 60,
                    child: Center(
                      child: AnimatedBuilder(
                        animation: _pulseController,
                        builder: (context, child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: List.generate(
                              _waveformHeights.length,
                              (index) {
                                final height = _waveformHeights[index] * 50;
                                return Container(
                                  width: 3,
                                  height: height.clamp(4.0, 50.0),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryBlue
                                        .withValues(alpha: 0.6 + index % 3 * 0.1),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, child) {
                    final scale = _isRecording ? _pulseAnimation.value : 1.0;
                    return Transform.scale(
                      scale: scale,
                      child: GestureDetector(
                        onTap: _toggleRecording,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: _isRecording ? 150 : 130,
                          height: _isRecording ? 150 : 130,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: _isRecording
                                ? const LinearGradient(
                                    colors: [
                                      AppColors.error,
                                      AppColors.primaryPink,
                                    ],
                                  )
                                : const LinearGradient(
                                    colors: [
                                      AppColors.primaryBlue,
                                      AppColors.primaryPurple,
                                    ],
                                  ),
                            boxShadow: [
                              BoxShadow(
                                color: _isRecording
                                    ? AppColors.error.withValues(alpha: 0.4)
                                    : AppColors.primaryBlue
                                        .withValues(alpha: 0.3),
                                blurRadius: _isRecording ? 30 : 15,
                                spreadRadius: _isRecording ? 5 : 2,
                              ),
                            ],
                          ),
                          child: Icon(
                            _isRecording ? Icons.mic : Icons.mic_none,
                            size: 56,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                if (_isRecording) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.fiber_manual_record,
                          color: AppColors.error,
                          size: 14,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Recording...',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.error,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                if (!_isRecording && !_isPlayingGuide) ...[
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.softYellow.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: AppColors.gold,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text(
                          '120 words · ~1 min read',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}