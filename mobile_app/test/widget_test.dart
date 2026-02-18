import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:classroom_assistant/main.dart'; // Ensure package name wraps correctly, 'mobile_app' is default in flutter create

void main() {
  testWidgets('App loads and shows home screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: ClassroomAssistantApp()));

    // Verify that our title is present
    expect(find.text('Edutechture\nClassroom Assistant'), findsOneWidget);
    expect(find.text('Create Lesson Plan'), findsOneWidget);
  });
}
