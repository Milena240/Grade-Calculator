part of 'grade_calculator_bloc.dart';

enum GradeStatus { initial, loading, loaded, calculated, error }

class GradeCalculatorState extends Equatable {
  final GradeStatus status;
  final GradeModel grades;

  const GradeCalculatorState({
    this.status = GradeStatus.initial,
    required this.grades,
  });

  factory GradeCalculatorState.initial(GradeModel initialGrades) {
    return GradeCalculatorState(
      status: GradeStatus.initial,
      grades: initialGrades,
    );
  }

  GradeCalculatorState copyWith({
    GradeStatus? status,
    GradeModel? grades,
  }) {
    return GradeCalculatorState(
      status: status ?? this.status,
      grades: grades ?? this.grades,
    );
  }

  @override
  List<Object> get props => [status, grades];
}