import 'package:habit_tracker/features/habit/data/datasources/habit_local_datasource_impl.dart';
import 'package:habit_tracker/features/habit/domain/entitites/habit.dart';

import '../../domain/repository/habit_repo.dart';
import '../datasources/habit_local_datasource.dart';
import '../models/habit_model.dart';

class HabitRepositoryImpl implements HabitRepo {
  final HabitLocalDatasource localDatasource;

  HabitRepositoryImpl(this.localDatasource);

  @override
  Future<void> addHabit(Habit habit) async {
    final model = HabitModel(
      id: habit.id,
      title: habit.title,
      completedDays: habit.completedDays,
      currentStreak: habit.currentStreak,
    );

    await localDatasource.addHabit(model);
  }

  @override
  Future<void> deleteHabit(String habitId) async {
    return await localDatasource.deleteHabit(habitId);
  }

  @override
  Future<Habit> getHabitById(String habitId) async {
    return await localDatasource.getHabitById(habitId);
  }

  @override
  Future<List<Habit>> getHabits() async {
    final models = await localDatasource.getHabits();
    return models;
  }

  @override
  Future<void> updateHabit(Habit habit) async {
    final model = HabitModel(
      id: habit.id,
      title: habit.title,
      completedDays: habit.completedDays,
      currentStreak: habit.currentStreak,
    );

    await localDatasource.updateHabit(model);
  }


}