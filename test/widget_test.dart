import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_crud/main.dart'; // uses MyApp

void main() {
  testWidgets('App loads without crashing', (WidgetTester tester) async {
    // Load app
    await tester.pumpWidget(const MyApp());

    // Check if MaterialApp + Scaffold load
    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
