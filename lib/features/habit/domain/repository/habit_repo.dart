import '../entitites/habit.dart';

abstract class HabitRepo {
  Future<void> addHabit(Habit habit);

  Future<List<Habit>> getHabits();

  Future<void> deleteHabit(String habitId);

  Future<Habit> getHabitById(String habitId);

  Future<void> updateHabit(Habit habit);
}