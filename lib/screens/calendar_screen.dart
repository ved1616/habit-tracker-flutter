import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/habit.dart';

class CalendarScreen extends StatefulWidget {
  final Habit habit;

  const CalendarScreen({super.key, required this.habit});

  @override
  State<CalendarScreen> createState() =>
      _CalendarScreenState();
}

class _CalendarScreenState
    extends State<CalendarScreen> {
  DateTime focusedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title:
          Text("${widget.habit.title} Calendar")),
      body: TableCalendar(
        focusedDay: focusedDay,
        firstDay:
        DateTime.utc(2020, 1, 1),
        lastDay:
        DateTime.utc(2030, 12, 31),
        calendarBuilders:
        CalendarBuilders(
          defaultBuilder:
              (context, day, _) {
            bool completed =
            widget.habit
                .isCompleted(day);

            return Container(
              margin:
              const EdgeInsets.all(6),
              decoration:
              BoxDecoration(
                color: completed
                    ? Colors.green
                    : Colors.grey
                    .shade300,
                shape:
                BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  "${day.day}",
                  style:
                  const TextStyle(
                      color: Colors
                          .black),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
