import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:simulador_status_online/main.dart';

void main() {
  testWidgets('App should start and show home screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app title is displayed
    expect(find.text('Simulador de Status Online'), findsOneWidget);
    
    // Verify that the search field is present
    expect(find.text('Buscar Usuários'), findsOneWidget);
    
    // Verify that the search hint text is present
    expect(find.text('Digite o nome do usuário...'), findsOneWidget);
  });

  testWidgets('Search field should work correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Find the search field
    final searchField = find.byType(TextField);
    expect(searchField, findsOneWidget);

    // Enter text in the search field
    await tester.enterText(searchField, 'Alice');
    await tester.pump();

    // Verify that the text was entered
    expect(find.text('Alice'), findsOneWidget);
  });

  testWidgets('User list should be displayed', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Wait for the initial load
    await tester.pumpAndSettle();

    // Verify that user cards are displayed (should find at least one)
    expect(find.byType(Card), findsWidgets);
    
    // Verify that user names are displayed
    expect(find.text('Alice'), findsOneWidget);
    expect(find.text('Bob'), findsOneWidget);
  });
}