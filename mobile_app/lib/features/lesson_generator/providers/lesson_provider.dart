import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/lesson_plan.dart';
import '../services/lesson_service.dart';

// Service Provider
final lessonServiceProvider = Provider((ref) => LessonService());

// State Logic
class LessonNotifier extends AsyncNotifier<LessonPlan?> {
  @override
  FutureOr<LessonPlan?> build() {
    return null;
  }

  Future<void> generateLesson(String subject, String classLevel, String topic) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(lessonServiceProvider);
      return await service.generateLesson(subject, classLevel, topic);
    });
  }
}

// State Provider
final lessonProvider = AsyncNotifierProvider<LessonNotifier, LessonPlan?>(LessonNotifier.new);
