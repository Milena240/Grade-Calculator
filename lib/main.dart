import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/grade_repository.dart';
import 'grade_calculator/bloc/grade_calculator_bloc.dart';
import 'router/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => GradeRepository(),
      child: BlocProvider(
        create: (context) => GradeCalculatorBloc(
          context.read<GradeRepository>(),
        ),
        child: MaterialApp.router(
          title: 'Final Grade Calculator',
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.teal,
            scaffoldBackgroundColor: const Color(0xFFF7F9FB),
            colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.teal).copyWith(
              primary: const Color(0xFF004D40),
              secondary: Colors.teal,
              surface: Colors.white,
            ),
            useMaterial3: true,
            appBarTheme: const AppBarTheme(
              elevation: 0,
              backgroundColor: Color(0xFF004D40),
              foregroundColor: Colors.white,
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              fillColor: Colors.white, 
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFB0BEC5)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.teal, width: 2.0),
              ),
            ),
          ),
          routerConfig: AppRouter.router,
        ),
      ),
    );
  }
}