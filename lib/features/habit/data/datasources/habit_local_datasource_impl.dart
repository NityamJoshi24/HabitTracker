import 'package:habit_tracker/features/habit/data/models/habit_model.dart';
import 'package:habit_tracker/features/habit/domain/entitites/habit.dart';
import 'package:hive/hive.dart';

import 'habit_local_datasource.dart';

class HabitLocalDatasourceImpl extends HabitLocalDatasource {
  static const String boxName = 'habits';

  Future<Box> _openBox() async {
    return await Hive.openBox(boxName);
  }

  @override
  Future<void> addHabit(HabitModel habit) async {
    final box = await _openBox();
    await box.put(habit.id, habit.toMap());
  }

  @override
  Future<void> deleteHabit(String habitId) async {
    final box = await _openBox();
    await box.delete(habitId);
  }

  @override
  Future<HabitModel> getHabitById(String habitId) async {
    final box = await _openBox();
    final data = box.get(habitId);

    if(data == null) {
      throw Exception('Habit not found');
    }

    return HabitModel.fromMap(Map<String, dynamic>.from(data));
  }

  @override
  Future<List<HabitModel>> getHabits() async {
    final box = await _openBox();

    return box.values
        .whereType<Map>()
        .map(
          (e) => HabitModel.fromMap(
        Map<String, dynamic>.from(e),
      ),
    )
        .toList();
  }


  @override
  Future<void> updateHabit(HabitModel habit) async {
    final box = await _openBox();
    await box.put(habit.id, habit.toMap());
  }

}