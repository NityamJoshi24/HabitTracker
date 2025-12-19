import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/habit_cubit.dart';
import '../cubits/habit_state.dart';
import 'habit_calendar_page.dart';

class HabitsPage extends StatelessWidget {
  const HabitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Habit Tracker'),
      ),
      body: BlocBuilder<HabitCubit, HabitState>(
        builder: (context, state) {
          if (state is HabitLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is HabitLoaded) {
            if (state.habits.isEmpty) {
              return const Center(
                child: Text('No habits yet'),
              );
            }

            return AnimatedSwitcher(duration: Duration(microseconds: 300),
            child: ListView.builder(
              key: ValueKey(state.habits.length),
              itemCount: state.habits.length,
              itemBuilder: (context, index) {
                final habit = state.habits[index];

                return InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (_) => HabitCalendarPage(habit: habit),
                    ));
                  },
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      title: Text(habit.title,
                        style: TextStyle(
                            fontWeight: FontWeight.bold
                        ),
                      ),
                      subtitle: Text('🔥 Streak: ${habit.currentStreak}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.check_circle, color: Colors.green),
                        onPressed: () {
                          context
                              .read<HabitCubit>()
                              .markHabitCompleted(habit.id, DateTime.now());
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
            );
          }

          if (state is HabitError) {
            return Center(
              child: Text(state.message),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddHabitDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Habit'),
      ),
    );
  }

  void _showAddHabitDialog(BuildContext pageContext) {
    final controller = TextEditingController();

    showDialog(
      context: pageContext,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Habit'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Habit name',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final title = controller.text.trim();
                if (title.isNotEmpty) {
                  // IMPORTANT: use pageContext, not dialogContext
                  pageContext.read<HabitCubit>().createHabit(title);
                }
                Navigator.pop(dialogContext);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }
}
