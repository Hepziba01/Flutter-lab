import 'package:flutter/material.dart';

void main() {
  runApp(const GroceryApp());
}

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grocery List Widgets Demo',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const ShoppingListLayoutScreen(),
    );
  }
}

class ShoppingListLayoutScreen extends StatelessWidget {
  // Static sample data to demonstrate the list layout
  final List<Map<String, dynamic>> shoppingItems = const [
    {'name': 'Bananas', 'quantity': '1 bunch', 'icon': Icons.bakery_dining, 'bought': false},
    {'name': 'Milk (Skim)', 'quantity': '1 carton', 'icon': Icons.local_drink, 'bought': true},
    {'name': 'Bread (Whole Wheat)', 'quantity': '1 loaf', 'icon': Icons.food_bank, 'bought': false},
    {'name': 'Cheese (Cheddar)', 'quantity': '200g', 'icon': Icons.fastfood, 'bought': false},
    {'name': 'Potatoes', 'quantity': '5 lbs', 'icon': Icons.category, 'bought': true},
    {'name': 'Tomatoes', 'quantity': '3 pcs', 'icon': Icons.category, 'bought': false},
    {'name': 'Eggs (Organic)', 'quantity': '1 dozen', 'icon': Icons.egg, 'bought': false},
  ];

  const ShoppingListLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Scaffold provides the basic screen structure (App Bar, Body, FAB)
    return Scaffold(
      appBar: AppBar(
        // 2. AppBar widget setup
        title: const Text('My Grocery Layout'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: const [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: null, // Placeholder action
          ),
        ],
      ),
      // 3. The main scrollable content
      body:
          // 4. ListView.builder creates a scrollable, dynamic list of widgets
          ListView.builder(
        itemCount: shoppingItems.length,
        itemBuilder: (context, index) {
          final item = shoppingItems[index];

          // 5. Card widget provides visual separation and structure for each item
          return Card(
            elevation: 1,
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child:
                // 6. ListTile is a specialized widget for list rows
                ListTile(
              // Leading: Icon on the left side
              leading: Icon(
                item['icon'] as IconData,
                color: item['bought'] ? Colors.grey : Colors.green[700],
              ),
              // Title: Main text content (item name)
              title: Text(
                item['name'] as String,
                style: TextStyle(
                  // Apply strikethrough if 'bought' is true
                  decoration: item['bought'] ? TextDecoration.lineThrough : null,
                  fontStyle: item['bought'] ? FontStyle.italic : null,
                  color: item['bought'] ? Colors.grey : Colors.black,
                ),
              ),
              // Subtitle: Secondary text content (quantity)
              subtitle: Text('Qty: ${item['quantity']}'),
              // Trailing: Widget on the right side (check/uncheck status)
              trailing: item['bought']
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : const Icon(Icons.circle_outlined, color: Colors.grey),
              onTap: () {
                // Interactivity placeholder for toggling bought status
                print('Tapped to toggle item: ${item['name']}');
              },
            ),
          );
        },
      ),
      // 7. FloatingActionButton for the primary action (Add New Item)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Add new item button pressed'); 
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}