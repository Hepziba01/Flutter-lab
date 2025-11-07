// test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// IMPORTANT: Ensure the import path below is correct for your project
import 'package:flutter_application_3/main.dart'; 

void main() {
  // Use the test name that matches your app's functionality
  testWidgets('Initial items and App Bar are displayed', (WidgetTester tester) async {
    
    // Build your app. Use the correct class name: GroceryApp or EyeCatchingGroceryApp
    await tester.pumpWidget(const GroceryApp()); 
    await tester.pumpAndSettle(); // Wait for the frame to settle

    // 1. Check for the title of the AppBar (from Exercise 3)
    expect(find.text('Interactive Grocery List'), findsOneWidget); 

    // 2. Check for an item that is present in your list data
    // (This confirms your list rendering logic is working)
    expect(find.text('Milk'), findsOneWidget); 
    
    // 3. Check for the Add button (FAB)
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}