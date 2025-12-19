import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../domain/entitites/habit.dart';

class HabitCalendarPage extends StatefulWidget {
  final Habit habit;
  const HabitCalendarPage({super.key, required this.habit});

  @override
  State<HabitCalendarPage> createState() => _HabitCalendarPageState();
}

class _HabitCalendarPageState extends State<HabitCalendarPage> {

  DateTime _focuedDay = DateTime.now();

  DateTime _normalize(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  bool _isCompleted(DateTime day) {
    return widget.habit.completedDays.any((d) => _normalize(d) == _normalize(day),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.habit.title),
      ),
      body: Padding(padding: EdgeInsets.all(16),
      child: TableCalendar(
        focusedDay: _focuedDay,
        firstDay: DateTime.utc(2020),
        lastDay: DateTime.utc(2100),
        calendarFormat: CalendarFormat.month,
        availableCalendarFormats: {
          CalendarFormat.month: 'Month',
        },
        onPageChanged: (day) {
          _focuedDay = day;
        },
        calendarBuilders: CalendarBuilders(
          defaultBuilder: (context, day, focusedDay) {
            if(_isCompleted(day)) {
              return Container(
                margin: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${day.day}',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            return null;
          }
          )
        )
      ),
      );
  }
}
