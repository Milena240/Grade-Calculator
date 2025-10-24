import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/grade_calculator_bloc.dart';
import '../bloc/grade_calculator_event.dart';
import 'widgets/grade_input_field.dart';
import 'widgets/homework_list_view.dart';

class GradeCalculatorPage extends StatelessWidget {
  const GradeCalculatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Final Grade Calculator'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: BlocConsumer<GradeCalculatorBloc, GradeCalculatorState>(
        listener: (context, state) {
        },
        builder: (context, state) {
          if (state.status == GradeStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          final grades = state.grades;
          final bool showFinalGrade = state.status == GradeStatus.calculated;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const HomeworkListView(),
                GradeInputField(
                  label: 'Participation & Attendance (10%)',
                  fieldName: 'participation',
                  initialValue: grades.participation,
                ),
                GradeInputField(
                  label: 'Group Presentation (10%)',
                  fieldName: 'groupPresentation',
                  initialValue: grades.groupPresentation,
                ),
                GradeInputField(
                  label: 'Midterm Exam 1 (10%)',
                  fieldName: 'midterm1',
                  initialValue: grades.midterm1,
                ),
                GradeInputField(
                  label: 'Midterm Exam 2 (20%)',
                  fieldName: 'midterm2',
                  initialValue: grades.midterm2,
                ),
                GradeInputField(
                  label: 'Final Project (30%)',
                  fieldName: 'finalProject',
                  initialValue: grades.finalProject,
                ),
                const SizedBox(height: 30),

                if (showFinalGrade)
                  Center(
                    child: Column(
                      children: [
                        const Text(
                          'Final Grade',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          grades.finalGrade.toStringAsFixed(2),
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.w900,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  const SizedBox(height: 100),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () => context.read<GradeCalculatorBloc>().add(CalculateFinalGradeRequested()),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('CALCULATE', style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}