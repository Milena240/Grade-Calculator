import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../grade_calculator/models/grade_model.dart';

class GradeRepository {
  static const String _gradesKey = 'user_grades';

  Future<GradeModel> loadGrades() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_gradesKey);

    if (jsonString != null) {
      try {
        final Map<String, dynamic> jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
        return GradeModel.fromJson(jsonMap);
      } catch (e) {
        return GradeModel.initial();
      }
    }
    return GradeModel.initial();
  }

  Future<void> saveGrades(GradeModel grades) async {
    final prefs = await SharedPreferences.getInstance();
    final GradeModel gradesToSave = grades.copyWith(finalGrade: 0.0); 
    final String jsonString = jsonEncode(gradesToSave.toJson());
    await prefs.setString(_gradesKey, jsonString);
  }
}