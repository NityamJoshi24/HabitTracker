import 'package:habit_tracker/core/usecases/usecase.dart';

import '../entitites/habit.dart';
import '../repository/habit_repo.dart';

class GetHabits implements UseCase<List<Habit>, NoParams> {
  final HabitRepo repo;

  GetHabits(this.repo);

  @override
  Future<List<Habit>> call(NoParams params) async {
    return await repo.getHabits();
  }
}

class NoParams {
  NoParams();
}