import 'package:flutter/material.dart';
import '../models/habit.dart';
import 'dart:math';
import 'package:intl/intl.dart';

class HabitProvider extends ChangeNotifier {
  final List<Habit> _habits = [];

  List<Habit> get habits => _habits;

  String _format(DateTime date) =>
      DateFormat('yyyy-MM-dd').format(date);

  void addHabit(String title) {
    _habits.add(Habit(
      id: Random().nextDouble().toString(),
      title: title,
    ));
    notifyListeners();
  }

  void toggleHabit(Habit habit, DateTime date) {
    final key = _format(date);
    habit.completedDays[key] =
    !(habit.completedDays[key] ?? false);
    notifyListeners();
  }
}
