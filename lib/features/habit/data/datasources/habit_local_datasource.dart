import '../../domain/entitites/habit.dart';
import '../models/habit_model.dart';

abstract class HabitLocalDatasource{
  Future<void> addHabit(HabitModel habit);
  Future<List<Habit>> getHabits();
  Future<HabitModel> getHabitById(String habitId);
  Future<void> updateHabit(HabitModel habit);
  Future<void> deleteHabit(String habitId);
}