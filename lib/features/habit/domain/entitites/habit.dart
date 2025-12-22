import 'package:equatable/equatable.dart';

class Habit extends Equatable {
  final String id;
  final String title;
  final Set<DateTime> completedDays;
  final int currentStreak;

  Habit({
    required this.id,
    required this.title,
    required this.completedDays,
    required this.currentStreak,
});

  @override
  List<Object?> get props => [
    id,
    title,
    completedDays,
    currentStreak,
  ];

  Habit copyWith({
    String? title,
   Set<DateTime>? completedDays,
   int? currentStreak,
}) {
    return Habit(
      id: id,
      title: title ?? this.title,
      completedDays: completedDays ?? this.completedDays,
      currentStreak: currentStreak ?? this.currentStreak,
    );
  }
}
