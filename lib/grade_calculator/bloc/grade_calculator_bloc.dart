import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import '../../../data/grade_repository.dart';
import '../models/grade_model.dart';
import 'grade_calculator_event.dart';

part 'grade_calculator_state.dart';

class GradeCalculatorBloc extends Bloc<GradeCalculatorEvent, GradeCalculatorState> {
  final GradeRepository _repository;

  GradeCalculatorBloc(this._repository)
      : super(GradeCalculatorState.initial(GradeModel.initial())) {
    on<LoadGradesRequested>(_onLoadGradesRequested);
    on<GradeUpdated>(_onGradeUpdated);
    on<HomeworkAdded>(_onHomeworkAdded);
    on<HomeworkUpdated>(_onHomeworkUpdated);
    on<HomeworkRemoved>(_onHomeworkRemoved);
    on<HomeworksReset>(_onHomeworksReset);
    on<CalculateFinalGradeRequested>(_onCalculateFinalGradeRequested);

    add(LoadGradesRequested());
  }


  Future<void> _onLoadGradesRequested(
      LoadGradesRequested event,
      Emitter<GradeCalculatorState> emit,
      ) async {
    emit(state.copyWith(status: GradeStatus.loading));
    try {
      final initialGrades = await _repository.loadGrades();
      emit(state.copyWith(status: GradeStatus.loaded, grades: initialGrades));
    } catch (e) {
      if (kDebugMode) print('Error loading grades: $e');
      emit(state.copyWith(status: GradeStatus.error));
    }
  }

  Future<void> _onGradeUpdated(
      GradeUpdated event,
      Emitter<GradeCalculatorState> emit,
      ) async {
    GradeModel updatedGrades = state.grades;
    final int safeGrade = event.grade.clamp(0, 100);

    switch (event.fieldName) {
      case 'midterm1':
        updatedGrades = updatedGrades.copyWith(midterm1: safeGrade);
        break;
      case 'midterm2':
        updatedGrades = updatedGrades.copyWith(midterm2: safeGrade);
        break;
      case 'participation':
        updatedGrades = updatedGrades.copyWith(participation: safeGrade);
        break;
      case 'groupPresentation':
        updatedGrades = updatedGrades.copyWith(groupPresentation: safeGrade);
        break;
      case 'finalProject':
        updatedGrades = updatedGrades.copyWith(finalProject: safeGrade);
        break;
      default:
        return;
    }

    emit(state.copyWith(grades: updatedGrades, status: GradeStatus.loaded));
    await _saveGrades();
  }

  Future<void> _onHomeworkAdded(
      HomeworkAdded event,
      Emitter<GradeCalculatorState> emit,
      ) async {
    final int safeGrade = event.grade.clamp(0, 100);
    final List<int> updatedHomeworks = List.from(state.grades.homeworks)..add(safeGrade);

    emit(state.copyWith(
      grades: state.grades.copyWith(homeworks: updatedHomeworks),
      status: GradeStatus.loaded,
    ));
    await _saveGrades();
  }

  Future<void> _onHomeworkUpdated(
      HomeworkUpdated event,
      Emitter<GradeCalculatorState> emit,
      ) async {
    final int safeGrade = event.grade.clamp(0, 100);
    final List<int> updatedHomeworks = List.from(state.grades.homeworks);

    if (event.index >= 0 && event.index < updatedHomeworks.length) {
      updatedHomeworks[event.index] = safeGrade;
    }

    emit(state.copyWith(
      grades: state.grades.copyWith(homeworks: updatedHomeworks),
      status: GradeStatus.loaded,
    ));
    await _saveGrades();
  }

  Future<void> _onHomeworkRemoved(
      HomeworkRemoved event,
      Emitter<GradeCalculatorState> emit,
      ) async {
    final List<int> updatedHomeworks = List.from(state.grades.homeworks)..removeAt(event.index);

    emit(state.copyWith(
      grades: state.grades.copyWith(homeworks: updatedHomeworks),
      status: GradeStatus.loaded,
    ));
    await _saveGrades();
  }

  Future<void> _onHomeworksReset(
      HomeworksReset event,
      Emitter<GradeCalculatorState> emit,
      ) async {
    const List<int> initialHomeworks = [100, 100, 100, 100];

    emit(state.copyWith(
      grades: state.grades.copyWith(homeworks: initialHomeworks),
      status: GradeStatus.loaded,
    ));
    await _saveGrades();
  }

  void _onCalculateFinalGradeRequested(
      CalculateFinalGradeRequested event,
      Emitter<GradeCalculatorState> emit,
      ) {
    final GradeModel current = state.grades;

    final double homeworkWeight = 0.20;
    double homeworkAverage = 0.0;
    if (current.homeworks.isNotEmpty) {
      final int totalScore = current.homeworks.reduce((a, b) => a + b);
      homeworkAverage = totalScore / current.homeworks.length;
    }

    final double finalGrade =
        (current.participation * 0.10) +
            (homeworkAverage * homeworkWeight) +
            (current.groupPresentation * 0.10) +
            (current.midterm1 * 0.10) +
            (current.midterm2 * 0.20) +
            (current.finalProject * 0.30);

    emit(state.copyWith(
      grades: current.copyWith(finalGrade: finalGrade),
      status: GradeStatus.calculated,
    ));
  }

  Future<void> _saveGrades() async {
    final gradesToSave = state.grades.copyWith(finalGrade: 0.0);
    await _repository.saveGrades(gradesToSave);
  }
}