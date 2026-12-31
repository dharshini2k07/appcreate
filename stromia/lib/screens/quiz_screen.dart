import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  bool _finished = false;

  static const _questions = [
    (
      question: 'How many days of emergency drinking water should you store?',
      options: ['1 day', '3 days', '10 days'],
      answerIndex: 1,
    ),
    (
      question: 'Where should you stay during high cyclone winds?',
      options: [
        'Near glass windows',
        'Indoors away from windows',
        'Under a tall tree',
      ],
      answerIndex: 1,
    ),
    (
      question: 'What should you avoid after a cyclone passes?',
      options: [
        'Downed power lines & floodwater',
        'Listening to radio updates',
        'Checking on family',
      ],
      answerIndex: 0,
    ),
    (
      question: 'What should you do if the wind suddenly stops during a cyclone?',
      options: [
        'Go outside immediately',
        'Stay indoors—it may be the calm eye of the storm',
        'Open all windows',
      ],
      answerIndex: 1,
    ),
    (
      question: 'Which item is essential in a cyclone emergency kit?',
      options: [
        'Torch / flashlight with extra batteries',
        'Video game console',
        'Heavy glass decorations',
      ],
      answerIndex: 0,
    ),
    (
      question: 'What should you do with main electricity if flooding starts?',
      options: [
        'Leave it on',
        'Switch it off safely',
        'Touch wet switches',
      ],
      answerIndex: 1,
    ),
    (
      question: 'Where should you keep important IDs and medicines?',
      options: [
        'In a waterproof bag',
        'On an open table',
        'Outside in the yard',
      ],
      answerIndex: 0,
    ),
    (
      question: 'What kind of water is safe to drink right after a cyclone?',
      options: [
        'Floodwater',
        'Boiled or bottled water',
        'Unfiltered river water',
      ],
      answerIndex: 1,
    ),
    (
      question: 'When should you evacuate to a cyclone shelter?',
      options: [
        'Early, when authorities advise',
        'After the roof blows off',
        'Never evacuate',
      ],
      answerIndex: 0,
    ),
    (
      question: 'What is the emergency helpline number for Police, Fire & Ambulance?',
      options: ['9999', '112', '555'],
      answerIndex: 1,
    ),
  ];

  void _answer(int selectedIndex) {
    if (selectedIndex == _questions[_currentIndex].answerIndex) {
      _score++;
    }
    setState(() {
      if (_currentIndex + 1 < _questions.length) {
        _currentIndex++;
      } else {
        _finished = true;
        LocalStorageService.saveQuizScore(_score, _questions.length);
      }
    });
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.emoji_events_rounded,
                      size: 56, color: Color(0xFF1565C0)),
                  const SizedBox(height: 12),
                  const Text(
                    'Quiz Completed!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D2B52),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your Score: $_score / ${_questions.length}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFF1565C0),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _restart,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Retry Quiz'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final q = _questions[_currentIndex];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Question ${_currentIndex + 1} of ${_questions.length}',
            style: const TextStyle(
              color: Color(0xFF5C7699),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                q.question,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D2B52),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(q.options.length, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: OutlinedButton(
                onPressed: () => _answer(i),
                child: Text(q.options[i]),
              ),
            );
          }),
        ],
      ),
    );
  }
}
