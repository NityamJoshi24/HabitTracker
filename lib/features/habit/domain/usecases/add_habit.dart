import 'package:habit_tracker/core/usecases/usecase.dart';
import 'package:habit_tracker/features/habit/domain/repository/habit_repo.dart';

import '../entitites/habit.dart';

class AddHabit implements UseCase<void, AddHabitParams> {
  final HabitRepo repo;

  AddHabit(this.repo);

  @override
  Future<void> call(AddHabitParams params) async {
    final habit = Habit(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: params.title.trim(),
      completedDays: {},
      currentStreak: 0,
    );

    await repo.addHabit(habit);
  }

}

class AddHabitParams {
  final String title;
  AddHabitParams(this.title);
}