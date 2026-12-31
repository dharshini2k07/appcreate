import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _checklistKey = 'completed_checklist_ids';
  static const String _quizScoreKey = 'latest_quiz_score';
  static const String _quizTotalKey = 'latest_quiz_total';

  static Future<List<String>> loadCompletedChecklistIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_checklistKey) ?? [];
  }

  static Future<void> saveCompletedChecklistIds(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_checklistKey, ids);
  }

  static Future<void> saveQuizScore(int score, int total) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_quizScoreKey, score);
    await prefs.setInt(_quizTotalKey, total);
  }

  static Future<({int score, int total})> loadQuizScore() async {
    final prefs = await SharedPreferences.getInstance();
    final score = prefs.getInt(_quizScoreKey) ?? 0;
    final total = prefs.getInt(_quizTotalKey) ?? 10;
    return (score: score, total: total);
  }
}
