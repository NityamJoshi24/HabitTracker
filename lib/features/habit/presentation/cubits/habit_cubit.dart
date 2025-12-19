import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habit_tracker/features/habit/domain/usecases/add_habit.dart';
import 'package:habit_tracker/features/habit/domain/usecases/complete_habit.dart';
import 'package:habit_tracker/features/habit/domain/usecases/get_habits.dart';

import 'habit_state.dart';

class HabitCubit extends Cubit<HabitState> {
  final AddHabit addHabit;
  final GetHabits getHabits;
  final CompleteHabit completeHabit;

  HabitCubit({
    required this.addHabit,
    required this.getHabits,
    required this.completeHabit,
}) : super(HabitInitial());


  Future<void> loadHabits() async {
    emit(HabitLoading());

    try{
      final habits = await getHabits(NoParams());
      emit(HabitLoaded(habits));
    }catch (e, stack) {
      debugPrint('LOAD HABITS ERROR: $e');
      debugPrint(stack.toString());
      emit(const HabitError('Failed to load habits'));
    }

  }

  Future<void> createHabit(String title) async {
    try{
      await addHabit(AddHabitParams(title));
      await loadHabits();
    }catch (e){
      emit(HabitError('Failed to create habit'));
    }
  }

  Future<void> markHabitCompleted(String habitId, DateTime date) async {
    try{
      await completeHabit(
        CompleteHabitParams(habitId: habitId, date: DateTime.now())
      );
      await loadHabits();
    }catch (e) {
      emit(HabitError('Failed to mark habit completed'));
    }
  }
}
