import 'package:habit_tracker/features/habit/domain/repository/habit_repo.dart';

import '../entitites/habit.dart';

class UpdateHabit{
  final HabitRepo repo;

  UpdateHabit(this.repo);

  Future<void> call(Habit habit){
    return repo.updateHabit(habit);
  }
}