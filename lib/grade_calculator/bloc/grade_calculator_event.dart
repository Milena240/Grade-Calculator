import 'package:equatable/equatable.dart';

abstract class GradeCalculatorEvent extends Equatable {
  const GradeCalculatorEvent();

  @override
  List<Object> get props => [];
}

class LoadGradesRequested extends GradeCalculatorEvent {}

class GradeUpdated extends GradeCalculatorEvent {
  final String fieldName;
  final int grade;

  const GradeUpdated({required this.fieldName, required this.grade});

  @override
  List<Object> get props => [fieldName, grade];
}

class HomeworkAdded extends GradeCalculatorEvent {
  final int grade;

  const HomeworkAdded({required this.grade});

  @override
  List<Object> get props => [grade];
}

class HomeworkUpdated extends GradeCalculatorEvent {
  final int index;
  final int grade;

  const HomeworkUpdated({required this.index, required this.grade});

  @override
  List<Object> get props => [index, grade];
}

class HomeworkRemoved extends GradeCalculatorEvent {
  final int index;

  const HomeworkRemoved({required this.index});

  @override
  List<Object> get props => [index];
}

class HomeworksReset extends GradeCalculatorEvent {}

class CalculateFinalGradeRequested extends GradeCalculatorEvent {}