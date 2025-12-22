import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'features/habit/presentation/cubits/habit_cubit.dart';
import 'injection_container.dart' as di;
import 'features/habit/presentation/pages/habits_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HabitCubit(
        addHabit: di.sl(),
        getHabits: di.sl(),
        completeHabit: di.sl(),
        deleteHabit: di.sl(),
        updateHabit: di.sl(),
      )..loadHabits(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.deepPurple,
          brightness: Brightness.light
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.deepPurple,
          brightness: Brightness.dark
        ),
        home: HabitsPage(),
      ),
    );
  }
}
