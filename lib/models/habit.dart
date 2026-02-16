import 'package:intl/intl.dart';

class Habit {
  final String id;
  final String title;
  final Map<String, bool> completedDays;

  Habit({
    required this.id,
    required this.title,
    Map<String, bool>? completedDays,
  }) : completedDays = completedDays ?? {};

  String _format(DateTime date) =>
      DateFormat('yyyy-MM-dd').format(date);

  bool isCompleted(DateTime date) {
    return completedDays[_format(date)] ?? false;
  }

  int getStreak() {
    int streak = 0;
    DateTime today = DateTime.now();

    while (isCompleted(today)) {
      streak++;
      today = today.subtract(const Duration(days: 1));
    }
    return streak;
  }

  int getWeeklyCount() {
    int count = 0;
    for (int i = 0; i < 7; i++) {
      final day = DateTime.now()
          .subtract(Duration(days: i));
      if (isCompleted(day)) count++;
    }
    return count;
  }
}
