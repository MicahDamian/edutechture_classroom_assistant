import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/lesson_provider.dart';
import '../models/lesson_plan.dart';

class LessonOutputScreen extends ConsumerWidget {
  const LessonOutputScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lessonState = ref.watch(lessonProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lesson Plan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
               // Placeholder for share functionality
               ScaffoldMessenger.of(context).showSnackBar(
                 const SnackBar(content: Text('Sharing not implemented in MVP')),
               );
            },
          ),
        ],
      ),
      body: lessonState.when(
        data: (lesson) {
          if (lesson == null) {
            return const Center(child: Text('No lesson generated.'));
          }
          return _buildLessonContent(context, lesson);
        },
        loading: () => const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Generating Lesson...'),
            ],
          ),
        ),
        error: (err, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Error: $err',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLessonContent(BuildContext context, LessonPlan lesson) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSection('Objectives', lesson.objectives.map((o) => '• $o').join('\n')),
          _buildSection('Introduction', lesson.introduction),
          _buildSection('Activities', lesson.activities),
          _buildSection('Assessment', lesson.assessment.map((a) => '? $a').join('\n')),
          _buildSection('Summary', lesson.summary),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () {
              final text = _formatForCopy(lesson);
              Clipboard.setData(ClipboardData(text: text));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Copied to clipboard')),
              );
            },
            icon: const Icon(Icons.copy),
            label: const Text('Copy Lesson Plan'),
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00695C),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Text(
              content,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  String _formatForCopy(LessonPlan lesson) {
    return '''
LESSON PLAN

OBJECTIVES:
${lesson.objectives.join('\n')}

INTRODUCTION:
${lesson.introduction}

ACTIVITIES:
${lesson.activities}

ASSESSMENT:
${lesson.assessment.join('\n')}

SUMMARY:
${lesson.summary}
''';
  }
}
