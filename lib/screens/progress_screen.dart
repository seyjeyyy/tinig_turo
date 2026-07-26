import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/glass_card.dart';
import '../widgets/progress_ring.dart';
import '../services/mock_data_service.dart';
import '../models/reading_session.dart';

class ProgressScreen extends StatelessWidget {
  final MockDataService dataService;

  const ProgressScreen({super.key, required this.dataService});

  @override
  Widget build(BuildContext context) {
    final history = MockDataService.readingHistory;
    final latestSession = history.isNotEmpty ? history.first : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        children: [
          // ─── Latest Session Feedback ────────────────────────────
          if (latestSession != null) ...[
            _buildFeedbackHeader(latestSession),
            const SizedBox(height: 12),
            // Metrics row
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    icon: Icons.check_circle,
                    label: 'Accuracy',
                    value: '${(latestSession.accuracy * 100).toInt()}%',
                    color: AppColors.primaryGreen,
                    progress: latestSession.accuracy,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildMetricCard(
                    icon: Icons.speed,
                    label: 'Reading Speed',
                    value: '${latestSession.wordsPerMinute} WPM',
                    color: AppColors.primaryBlue,
                    progress: latestSession.readingSpeed,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildMetricCard(
                    icon: Icons.favorite,
                    label: 'Confidence',
                    value: '${(latestSession.confidence * 100).toInt()}%',
                    color: AppColors.primaryPink,
                    progress: latestSession.confidence,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ─── Waveform Comparison ──────────────────────────────
            GlassCard(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.waves,
                        color: AppColors.primaryPurple,
                        size: 22,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Reading Pace Comparison',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Teacher waveform
                  _buildWaveformRow(
                    label: 'Teacher',
                    color: AppColors.primaryGreen,
                    values: [0.8, 0.9, 0.7, 0.85, 0.9, 0.75, 0.8, 0.85],
                  ),
                  const SizedBox(height: 8),
                  // Student waveform
                  _buildWaveformRow(
                    label: 'You',
                    color: AppColors.primaryBlue,
                    values: [0.6, 0.7, 0.5, 0.75, 0.8, 0.6, 0.7, 0.65],
                  ),
                  const SizedBox(height: 12),
                  // Legend
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildLegendDot(AppColors.primaryGreen, 'Expected Pace'),
                      const SizedBox(width: 20),
                      _buildLegendDot(AppColors.primaryBlue, 'Your Pace'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ─── Words Breakdown ──────────────────────────────────
            GlassCard(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.text_snippet,
                        color: AppColors.primaryOrange,
                        size: 22,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Reading Breakdown',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildBreakdownItem(
                          emoji: '✅',
                          label: 'Correct',
                          value: '${latestSession.correctWords}',
                          total: '${latestSession.totalWords}',
                          color: AppColors.primaryGreen,
                        ),
                      ),
                      Expanded(
                        child: _buildBreakdownItem(
                          emoji: '⭐',
                          label: 'Stars Earned',
                          value: '${latestSession.starsEarned}',
                          total: '5',
                          color: AppColors.gold,
                        ),
                      ),
                      Expanded(
                        child: _buildBreakdownItem(
                          emoji: '💎',
                          label: 'Points',
                          value: '${latestSession.pointsEarned}',
                          total: '',
                          color: AppColors.primaryPurple,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 12),

          // ─── Reading History ────────────────────────────────────
          const Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 4, bottom: 8),
              child: Text(
                '📖 Recent Sessions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ),
          ),
          ...history.map((session) => _buildHistoryCard(session)),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildFeedbackHeader(ReadingSession session) {
    final accuracy = session.accuracy;
    String emoji;
    String message;
    Color color;

    if (accuracy >= 0.9) {
      emoji = '🌟';
      message = 'Outstanding Reading!';
      color = AppColors.primaryGreen;
    } else if (accuracy >= 0.8) {
      emoji = '👏';
      message = 'Great Job!';
      color = AppColors.primaryBlue;
    } else if (accuracy >= 0.7) {
      emoji = '💪';
      message = 'Good Effort!';
      color = AppColors.primaryOrange;
    } else {
      emoji = '📖';
      message = 'Keep Practicing!';
      color = AppColors.primaryPink;
    }

    return GlassCard(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      borderColor: color.withValues(alpha: 0.3),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 36)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  session.storyTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textMedium,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${(accuracy * 100).toInt()}%',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required double progress,
  }) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ProgressRing(
            progress: progress,
            size: 80,
            strokeWidth: 8,
            progressColor: color,
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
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
      ),
    );
  }

  Widget _buildWaveformRow({
    required String label,
    required Color color,
    required List<double> values,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 60,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
        Expanded(
          child: SizedBox(
            height: 30,
            child: CustomPaint(
              size: const Size(double.infinity, 30),
              painter: _WaveformPainter(
                values: values,
                color: color,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLegendDot(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(width: 6),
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

  Widget _buildBreakdownItem({
    required String emoji,
    required String label,
    required String value,
    required String total,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 4),
          Text(
            total.isNotEmpty ? '$value / $total' : value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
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
      ),
    );
  }

  Widget _buildHistoryCard(ReadingSession session) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final dateStr =
        '${months[session.date.month - 1]} ${session.date.day}, ${session.date.year}';

    return GlassCard(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          // Stars
          Row(
            children: List.generate(
              session.starsEarned,
              (i) => const Icon(Icons.star, color: AppColors.gold, size: 18),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.storyTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  dateStr,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textMedium,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '${(session.accuracy * 100).toInt()}%',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${session.wordsPerMinute} wpm',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMedium,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '+${session.pointsEarned}',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.gold,
            ),
          ),
        ],
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final List<double> values;
  final Color color;

  _WaveformPainter({required this.values, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final barWidth = size.width / (values.length * 2);

    for (int i = 0; i < values.length; i++) {
      final x = i * barWidth * 2 + barWidth;
      final height = values[i] * size.height;
      final y = (size.height - height) / 2;

      if (i == 0) {
        path.moveTo(x, y + height);
      }
      path.lineTo(x, y + height);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter oldDelegate) {
    return oldDelegate.values != values;
  }
}