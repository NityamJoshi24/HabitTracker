import 'package:habit_tracker/core/usecases/usecase.dart';
import 'package:habit_tracker/features/habit/domain/repository/habit_repo.dart';

class CompleteHabit implements UseCase<void, CompleteHabitParams> {
  final HabitRepo repo;

  CompleteHabit(this.repo);


  @override
  Future<void> call(CompleteHabitParams params) async {

    final habit = await repo.getHabitById(params.habitId);

    final today = DateTime(
      params.date.year,
      params.date.month,
      params.date.day,
    );

    if(habit.completedDays.contains(today)){
      return ;
    }

    final updatedCompletedDays = Set<DateTime>.from(habit.completedDays)
    ..add(today);

    final yesterday = today.subtract(Duration(days: 1));

    final updatedStreak = habit.completedDays.contains(yesterday)
    ? habit.currentStreak + 1
    : 1;

    final updatedHabit = habit.copyWith(
      completedDays: updatedCompletedDays,
      currentStreak: updatedStreak,
    );

    await repo.updateHabit(updatedHabit);

  }
}

class CompleteHabitParams {
  final String habitId;
  final DateTime date;

  CompleteHabitParams({
    required this.habitId,
    required this.date});
}