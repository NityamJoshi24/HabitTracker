import 'package:habit_tracker/features/habit/domain/repository/habit_repo.dart';

class DeleteHabit {
  final HabitRepo repo;

  DeleteHabit(this.repo);

  Future<void> call(String id) {
    return repo.deleteHabit(id);
  }
}