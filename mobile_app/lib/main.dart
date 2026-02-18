import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/lesson_generator/screens/home_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: ClassroomAssistantApp(),
    ),
  );
}

class ClassroomAssistantApp extends StatelessWidget {
  const ClassroomAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classroom Assistant',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
