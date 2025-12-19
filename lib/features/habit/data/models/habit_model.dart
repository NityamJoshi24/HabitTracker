import '../../domain/entitites/habit.dart';

class HabitModel extends Habit {
  HabitModel({
    required super.id,
    required super.title,
    required super.completedDays,
    required super.currentStreak,
});

  factory HabitModel.fromMap(Map<String, dynamic> map) {
    return HabitModel(
      id: map['id'] as String,
      title: map['title'] as String,
      completedDays: (map['completedDays'] as List)
          .map((e) => DateTime.parse(e as String))
          .toSet(),
      currentStreak: map['currentStreak'] as int,
    );
  }


  Map<String, dynamic> toMap() {
    return{
      'id': id,
      'title': title,
      'completedDays': completedDays.map((e) => e.toIso8601String()).toList(),
      'currentStreak': currentStreak,
    };
  }
}