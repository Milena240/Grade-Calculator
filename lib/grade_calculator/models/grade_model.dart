import 'package:equatable/equatable.dart';

class GradeModel extends Equatable {
  final List<int> homeworks;
  final int midterm1;
  final int midterm2;
  final int participation;
  final int groupPresentation;
  final int finalProject;
  final double finalGrade;

  const GradeModel({
    required this.homeworks,
    required this.midterm1,
    required this.midterm2,
    required this.participation,
    required this.groupPresentation,
    required this.finalProject,
    this.finalGrade = 0.0,
  });

  factory GradeModel.initial() {
    return const GradeModel(
      homeworks: [100, 100, 100, 100],
      midterm1: 100,
      midterm2: 100,
      participation: 100,
      groupPresentation: 100,
      finalProject: 100,
      finalGrade: 0.0,
    );
  }

  GradeModel copyWith({
    List<int>? homeworks,
    int? midterm1,
    int? midterm2,
    int? participation,
    int? groupPresentation,
    int? finalProject,
    double? finalGrade,
  }) {
    return GradeModel(
      homeworks: homeworks ?? this.homeworks,
      midterm1: midterm1 ?? this.midterm1,
      midterm2: midterm2 ?? this.midterm2,
      participation: participation ?? this.participation,
      groupPresentation: groupPresentation ?? this.groupPresentation,
      finalProject: finalProject ?? this.finalProject,
      finalGrade: finalGrade ?? this.finalGrade,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'homeworks': homeworks,
      'midterm1': midterm1,
      'midterm2': midterm2,
      'participation': participation,
      'groupPresentation': groupPresentation,
      'finalProject': finalProject,
    };
  }

  factory GradeModel.fromJson(Map<String, dynamic> json) {
    return GradeModel(
      homeworks: List<int>.from(json['homeworks'] as List<dynamic>),
      midterm1: json['midterm1'] as int,
      midterm2: json['midterm2'] as int,
      participation: json['participation'] as int,
      groupPresentation: json['groupPresentation'] as int,
      finalProject: json['finalProject'] as int,
    );
  }

  @override
  List<Object?> get props => [
    homeworks,
    midterm1,
    midterm2,
    participation,
    groupPresentation,
    finalProject,
    finalGrade
  ];
}