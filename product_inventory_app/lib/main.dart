// lib/main.dart

import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'grocery_item.dart';

void main() {
  // Ensure Flutter bindings are initialized before using plugins
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GroceryApp());
}

class GroceryApp extends StatelessWidget {
  const GroceryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grocery List',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const GroceryListScreen(),
    );
  }
}

class GroceryListScreen extends StatefulWidget {
  const GroceryListScreen({Key? key}) : super(key: key);

  @override
  State<GroceryListScreen> createState() => _GroceryListScreenState();
}

class _GroceryListScreenState extends State<GroceryListScreen> {
  // Reference to the database helper
  final dbHelper = DatabaseHelper.instance;

  // State variable to hold the list of items
  late Future<List<GroceryItem>> _itemsFuture;

  @override
  void initState() {
    super.initState();
    // Load the initial list of items when the widget is created
    _refreshItemList();
  }

  // Helper method to reload the list from the database
  void _refreshItemList() {
    setState(() {
      _itemsFuture = dbHelper.getAllItems();
    });
  }

  // --- UI CALLS TO DATABASEHELPER ---

  // Add a new item (example)
  void _addItem() async {
    // In a real app, you'd show a dialog to get name and quantity
    String name = "Apples";
    int quantity = 5;
    
    GroceryItem newItem = GroceryItem(name: name, quantity: quantity);
    await dbHelper.insert(newItem);
    
    _refreshItemList(); // Refresh the list in the UI
  }

  // Toggle the 'isChecked' status of an item
  void _toggleItem(GroceryItem item) async {
    // Create a new item with the toggled status
    GroceryItem updatedItem = GroceryItem(
      id: item.id,
      name: item.name,
      quantity: item.quantity,
      isChecked: !item.isChecked, // Invert the checked status
    );
    
    await dbHelper.update(updatedItem);
    _refreshItemList();
  }

  // Delete an item
  void _deleteItem(int id) async {
    await dbHelper.delete(id);
    _refreshItemList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grocery List (SQLite)'),
      ),
      body: FutureBuilder<List<GroceryItem>>(
        future: _itemsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No items in your list.'));
          }

          // We have data, display it in a ListView
          List<GroceryItem> items = snapshot.data!;
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return ListTile(
                title: Text(
                  item.name,
                  style: TextStyle(
                    decoration: item.isChecked
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                subtitle: Text('Quantity: ${item.quantity}'),
                leading: Checkbox(
                  value: item.isChecked,
                  onChanged: (bool? value) {
                    _toggleItem(item); // Call update function
                  },
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    _deleteItem(item.id!); // Call delete function
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem, // Call add function
        tooltip: 'Add Item',
        child: const Icon(Icons.add),
      ),
    );
  }
}