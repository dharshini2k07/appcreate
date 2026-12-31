import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../services/local_storage_service.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  int _checklistDone = 0;
  final int _checklistTotal = SampleCycloneData.initialChecklist().length;
  int _quizScore = 0;
  int _quizTotal = 10;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final completedIds = await LocalStorageService.loadCompletedChecklistIds();
    final quiz = await LocalStorageService.loadQuizScore();
    if (!mounted) return;
    setState(() {
      _checklistDone = completedIds.length;
      _quizScore = quiz.score;
      _quizTotal = quiz.total;
    });
  }

  @override
  Widget build(BuildContext context) {
    final checklistProgress =
        _checklistTotal == 0 ? 0.0 : _checklistDone / _checklistTotal;
    final checklistPct = (checklistProgress * 100).round();
    final quizProgress = _quizTotal == 0 ? 0.0 : _quizScore / _quizTotal;
    final overallProgress = (checklistProgress + quizProgress) / 2;
    final overallPct = (overallProgress * 100).round();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ProgressCard(
          icon: Icons.checklist_rounded,
          title: 'Preparedness Checklist',
          subtitle: 'Complete your emergency kit & home safety steps.',
          progress: checklistProgress,
          valueLabel: '$checklistPct% Ready',
        ),
        const SizedBox(height: 12),
        _ProgressCard(
          icon: Icons.quiz_rounded,
          title: 'Safety Quiz Mastery',
          subtitle: 'Test your knowledge on cyclone response.',
          progress: quizProgress,
          valueLabel: '$_quizScore / $_quizTotal Correct',
        ),
        const SizedBox(height: 12),
        _ProgressCard(
          icon: Icons.verified_user_rounded,
          title: 'Overall Readiness',
          subtitle: 'Combined checklist & safety quiz progress.',
          progress: overallProgress,
          valueLabel: '$overallPct% Complete',
        ),
      ],
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final double progress;
  final String valueLabel;

  const _ProgressCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.valueLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFE3F2FD),
                  child: Icon(icon, color: const Color(0xFF1565C0)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D2B52),
                    ),
                  ),
                ),
                Text(
                  valueLabel,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1565C0),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(color: Color(0xFF5C7699), fontSize: 13),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
              backgroundColor: const Color(0xFFE3F2FD),
              color: const Color(0xFF1565C0),
            ),
          ],
        ),
      ),
    );
  }
}
