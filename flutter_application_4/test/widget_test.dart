// test/widget_test.dart

import 'package:flutter_test/flutter_test.dart';

// 🛑 Replace 'your_project_name' with the actual name shown in your VS Code Explorer!
// Assuming your project is named 'flutter_application_4' based on previous context:
import 'package:flutter_application_4/main.dart'; 

void main() {
  testWidgets('Budget calculator screen loads and displays input fields', (WidgetTester tester) async {
    
    // Build your Budget Calculator App (The class name is correct)
    await tester.pumpWidget(const BudgetApp());
    await tester.pumpAndSettle(); 

    // Assertions (Test logic is fine)
    expect(find.text('Monthly Grocery Budget Planner'), findsOneWidget); 
    expect(find.text('Monthly Income'), findsOneWidget); 
    expect(find.text('Calculate Balance'), findsOneWidget);
    expect(find.text('Enter your budget details above.'), findsOneWidget);
  });
}