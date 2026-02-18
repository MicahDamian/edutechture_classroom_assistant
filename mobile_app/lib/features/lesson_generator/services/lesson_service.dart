import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/lesson_plan.dart';

class LessonService {
  // Use 10.0.2.2 for Android Emulator, localhost for iOS simulator
  static String get baseUrl {
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:3000';
    } else if (Platform.isIOS) {
      return 'http://localhost:3000';
    } else {
      return 'http://localhost:3000';
    }
  }

  Future<LessonPlan> generateLesson(
    String subject,
    String classLevel,
    String topic,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/generate-lesson'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'subject': subject,
          'classLevel': classLevel,
          'topic': topic,
        }),
      );

      if (response.statusCode == 200) {
        return LessonPlan.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to generate lesson: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e. Make sure the backend server is running.');
    }
  }
}
