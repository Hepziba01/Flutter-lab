// lib/grocery_item.dart

class GroceryItem {
  final int? id; // Nullable for new items that don't have an ID yet
  final String name;
  final int quantity;
  final bool isChecked;

  GroceryItem({
    this.id,
    required this.name,
    required this.quantity,
    this.isChecked = false, // Default to not checked
  });

  // Convert a GroceryItem object into a Map.
  // The keys must correspond to the names of the columns in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'isChecked': isChecked ? 1 : 0, // SQLite uses 1 for true, 0 for false
    };
  }

  // A factory constructor to create a GroceryItem from a Map
  factory GroceryItem.fromMap(Map<String, dynamic> map) {
    return GroceryItem(
      id: map['id'],
      name: map['name'],
      quantity: map['quantity'],
      isChecked: map['isChecked'] == 1, // Convert 1/0 back to true/false
    );
  }

  // Helper method to make debugging easier
  @override
  String toString() {
    return 'GroceryItem(id: $id, name: $name, quantity: $quantity, isChecked: $isChecked)';
  }
}