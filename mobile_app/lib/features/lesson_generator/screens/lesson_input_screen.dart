import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/lesson_provider.dart';
import 'lesson_output_screen.dart';

class LessonInputScreen extends ConsumerStatefulWidget {
  const LessonInputScreen({super.key});

  @override
  ConsumerState<LessonInputScreen> createState() => _LessonInputScreenState();
}

class _LessonInputScreenState extends ConsumerState<LessonInputScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedSubject;
  String? _selectedClassLevel;
  final _topicController = TextEditingController();

  final List<String> _subjects = [
    'Mathematics',
    'English Language',
    'Basic Science',
    'Social Studies',
    'Civic Education',
    'Agricultural Science',
    'Computer Science'
  ];

  final List<String> _classLevels = [
    'Primary 1', 'Primary 2', 'Primary 3', 'Primary 4', 'Primary 5', 'Primary 6',
    'JSS 1', 'JSS 2', 'JSS 3', 'SSS 1', 'SSS 2', 'SSS 3'
  ];

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final subject = _selectedSubject!;
      final classLevel = _selectedClassLevel!;
      final topic = _topicController.text;

      // Unfocus keyboard
      FocusScope.of(context).unfocus();

      // Trigger generation
      await ref.read(lessonProvider.notifier).generateLesson(subject, classLevel, topic);

      // Navigate to output if successful (handled by listening to state changes ideally, 
      // but for simplicity we allow observing the state push)
      if (mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const LessonOutputScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Lesson Plan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Generate a classroom-ready lesson plan in seconds.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 32),
              
              // Subject Dropdown
              DropdownButtonFormField<String>(
                value: _selectedSubject,
                decoration: const InputDecoration(labelText: 'Subject'),
                items: _subjects.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (val) => setState(() => _selectedSubject = val),
                validator: (val) => val == null ? 'Please select a subject' : null,
              ),
              const SizedBox(height: 24),

              // Class Level Dropdown
              DropdownButtonFormField<String>(
                value: _selectedClassLevel,
                decoration: const InputDecoration(labelText: 'Class Level'),
                items: _classLevels.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => setState(() => _selectedClassLevel = val),
                validator: (val) => val == null ? 'Please select a class' : null,
              ),
              const SizedBox(height: 24),

              // Topic Input
              TextFormField(
                controller: _topicController,
                decoration: const InputDecoration(
                  labelText: 'Lesson Topic',
                  hintText: 'e.g. Introduction to Fractions',
                ),
                validator: (val) => (val == null || val.isEmpty) ? 'Please enter a topic' : null,
              ),
              const SizedBox(height: 48),

              // Generate Button
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Generate Lesson Plan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
