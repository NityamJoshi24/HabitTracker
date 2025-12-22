import 'package:get_it/get_it.dart';
import 'package:habit_tracker/features/habit/data/datasources/habit_local_datasource.dart';
import 'package:habit_tracker/features/habit/data/datasources/habit_local_datasource_impl.dart';
import 'package:habit_tracker/features/habit/data/repository/habit_repository_impl.dart';
import 'package:habit_tracker/features/habit/domain/repository/habit_repo.dart';
import 'package:habit_tracker/features/habit/domain/usecases/add_habit.dart';
import 'package:habit_tracker/features/habit/domain/usecases/get_habits.dart';

import 'features/habit/domain/usecases/complete_habit.dart';
import 'features/habit/domain/usecases/delete_habit.dart';
import 'features/habit/domain/usecases/update_habit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton<HabitLocalDatasource>(
      () => HabitLocalDatasourceImpl(),
  );

  sl.registerLazySingleton<HabitRepo>(() => HabitRepositoryImpl(sl()));

  sl.registerLazySingleton(() => AddHabit(sl()));
  sl.registerLazySingleton(() => GetHabits(sl()));
  sl.registerLazySingleton(() => CompleteHabit(sl()));
  sl.registerLazySingleton(() => DeleteHabit(sl()));
  sl.registerLazySingleton(() => UpdateHabit(sl()));
}
