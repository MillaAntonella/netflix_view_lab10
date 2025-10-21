// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:netflix_view_lab10/main.dart';

void main() {
  testWidgets('Netflix app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NetflixApp());

    // Verify that Netflix logo text is present
    expect(find.text('NETFLIX'), findsWidgets);

    // Verify that main headline is present
    expect(find.text('Películas y series ilimitadas y mucho más'), findsOneWidget);

    // Verify that email input field is present
    expect(find.byType(TextField), findsOneWidget);

    // Verify that "Comenzar" button is present
    expect(find.text('Comenzar'), findsOneWidget);
  });

  testWidgets('Navigation to FAQ screen test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NetflixApp());

    // Wait for the app to settle
    await tester.pumpAndSettle();

    // Scroll down to find the FAQ button
    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pumpAndSettle();

    // Find and tap the FAQ button
    final faqButton = find.text('Preguntas frecuentes');
    expect(faqButton, findsOneWidget);
    
    await tester.tap(faqButton);
    await tester.pumpAndSettle();

    // Verify we're on the FAQ screen
    expect(find.text('Preguntas frecuentes'), findsWidgets);
    expect(find.text('¿Qué es Netflix?'), findsOneWidget);
  });

  testWidgets('FAQ item expansion test', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const NetflixApp());
    await tester.pumpAndSettle();

    // Navigate to FAQ screen
    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pumpAndSettle();
    
    await tester.tap(find.text('Preguntas frecuentes'));
    await tester.pumpAndSettle();

    // Find the first FAQ item
    final firstFaq = find.text('¿Qué es Netflix?');
    expect(firstFaq, findsOneWidget);

    // Initially, the answer should not be visible (or partially visible)
    final answer = find.textContaining('Netflix es un servicio de streaming');
    
    // Tap to expand
    await tester.tap(firstFaq);
    await tester.pumpAndSettle();

    // Now the answer should be visible
    expect(answer, findsOneWidget);

    // Tap again to collapse
    await tester.tap(firstFaq);
    await tester.pumpAndSettle();
  });
}