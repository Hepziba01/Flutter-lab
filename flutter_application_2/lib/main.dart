import 'package:flutter/material.dart';

void main() {
  runApp(const GroceryApp());
}

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Customized Grocery List',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: false, 
      ),
      home: const GroceryListScreen(),
    );
  }
}

// Data Model to represent a single grocery item
class GroceryItem {
  final String name;
  final String quantity;
  final String imagePath;

  const GroceryItem({
    required this.name,
    required this.quantity,
    required this.imagePath,
  });
}

// -----------------------------------------------------
// 1. Custom Reusable Widget (MyListItem equivalent)
// -----------------------------------------------------
class GroceryListItem extends StatelessWidget {
  final GroceryItem item;

  const GroceryListItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Card gives a nice, elevated, container look
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 10.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        // Row lays out Image, Details, and Button horizontally
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // LEFT SIDE: Image Asset
            Container(
              width: 70,
              height: 70,
              clipBehavior: Clip.antiAlias, // Clips the image to the container shape
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Image.asset(
                item.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  // Display a fallback icon if the image is missing
                  return const Icon(Icons.broken_image, size: 40, color: Colors.red);
                },
              ),
            ),

            const SizedBox(width: 15.0),

            // CENTER: Item Details (using Column for vertical text stacking)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18.0,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    'Needs: ${item.quantity}',
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),

            // RIGHT SIDE: Action Button
            OutlinedButton.icon(
              icon: const Icon(Icons.check),
              label: const Text('Bought'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.green,
                side: const BorderSide(color: Colors.green, width: 1.5),
              ),
              onPressed: () {
                // Interactivity placeholder
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Toggled ${item.name} status.')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------
// 2. Main Screen Using the Customized ListView
// -----------------------------------------------------
class GroceryListScreen extends StatelessWidget {
  // Sample data using the local image paths
  // NOTE: These paths must match the file names you placed in assets/images/
  final List<GroceryItem> items = const [
    GroceryItem(name: 'Milk', quantity: '1 gallon', imagePath: 'assets/images/Milk.jpg'),
    GroceryItem(name: 'Bread', quantity: '1 loaf', imagePath: 'assets/images/Bread.jpg'),
    GroceryItem(name: 'Eggs', quantity: '1 dozen', imagePath: 'assets/images/eggs.jpg'),
    GroceryItem(name: 'Cheese', quantity: '1 block', imagePath: 'assets/images/cheese.jpg'),
    GroceryItem(name: 'Chicken Breast', quantity: '2 lbs', imagePath: 'assets/images/chick.jpg'),
    GroceryItem(name: 'Cereal', quantity: '1 box', imagePath: 'assets/images/cereal.jpg'), // Ensure you add this image
  ];

  const GroceryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customized Shopping List', style: TextStyle(letterSpacing: 1.0)),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      // ListView.builder is the most efficient way to render long, dynamic lists
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          // Pass the data object to the custom widget
          return GroceryListItem(item: items[index]);
        },
      ),
    );
  }
}