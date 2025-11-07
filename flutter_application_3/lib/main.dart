// main.dart

import 'package:flutter/material.dart';

void main() {
  runApp(const GroceryApp());
}

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grocery List Forms Demo',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const ShoppingListScreen(),
    );
  }
}

// Data model (simple class for clarity)
class GroceryItem {
  final String name;
  final String quantity;
  final IconData icon;

  const GroceryItem({required this.name, required this.quantity, required this.icon});
}

// -----------------------------------------------------------------
// STATEFUL MAIN SCREEN to manage the list data
// -----------------------------------------------------------------
class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  // Initial list of items (State managed here)
  final List<GroceryItem> _shoppingItems = [
    const GroceryItem(name: 'Bananas', quantity: '1 bunch', icon: Icons.bakery_dining),
    const GroceryItem(name: 'Milk', quantity: '1 carton', icon: Icons.local_drink),
    const GroceryItem(name: 'Bread', quantity: '1 loaf', icon: Icons.food_bank),
  ];

  // Function called by the FAB to open the form
  void _addItem() async {
    // Navigate and wait for the result (the new item)
    final newItem = await Navigator.of(context).push<GroceryItem>(
      MaterialPageRoute(
        builder: (context) => const AddItemScreen(),
      ),
    );

    // If an item was successfully returned, update the state
    if (newItem != null) {
      setState(() {
        _shoppingItems.add(newItem);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Grocery List'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: _shoppingItems.length,
        itemBuilder: (context, index) {
          final item = _shoppingItems[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child: ListTile(
              leading: Icon(item.icon, color: Colors.green[700]),
              title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Qty: ${item.quantity}'),
              trailing: const Icon(Icons.circle_outlined, color: Colors.grey),
              onTap: () {
                // Interactivity: Tapping the item
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped ${item.name}')),
                );
              },
            ),
          );
        },
      ),
      // FAB calls the _addItem function
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}
// -----------------------------------------------------------------
// END OF MAIN SCREEN
// -----------------------------------------------------------------

// Add Item Form Screen (Append this class to your main.dart file)

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  // GlobalKey is necessary for form validation and saving
  final _formKey = GlobalKey<FormState>();
  
  // Variables to hold the form input values
  String _itemName = '';
  String _itemQuantity = '';

  void _saveItem() {
    // 1. Validate the form: checks if all TextFormField validators return null
    if (_formKey.currentState!.validate()) {
      // 2. Save the form: triggers the onSaved callback on all TextFormFields
      _formKey.currentState!.save();
      
      // 3. Close the screen and return the new data object
      final newItem = GroceryItem(
        name: _itemName,
        quantity: _itemQuantity,
        icon: Icons.shopping_basket_outlined, // Default icon for new items
      );
      
      // The pop function sends the 'newItem' back to the calling screen
      Navigator.of(context).pop(newItem);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Item'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // The main Form widget wraps all input fields
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Input 1: Item Name (Required field with Validation)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Item Name',
                  hintText: 'e.g., Cheddar Cheese',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.label),
                ),
                // Validator: Ensures the field is not empty
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter an item name.';
                  }
                  return null; // Input is valid
                },
                // onSaved: Stores the validated value in the state variable
                onSaved: (value) {
                  _itemName = value!.trim();
                },
              ),
              const SizedBox(height: 16.0),
              
              // Input 2: Quantity (Optional field)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Quantity Needed',
                  hintText: 'e.g., 200g or 3 lbs',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.numbers),
                ),
                onSaved: (value) {
                  // If the user leaves it blank, default to '1 item'
                  _itemQuantity = value!.trim().isEmpty ? '1 item' : value.trim();
                },
              ),
              const SizedBox(height: 30.0),
              
              // Submission Button
              ElevatedButton.icon(
                onPressed: _saveItem, // Calls the function to validate and save
                icon: const Icon(Icons.save),
                label: const Text('Save to List'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}