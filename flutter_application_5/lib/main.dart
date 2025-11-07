import 'package:flutter/material.dart';

// -----------------------------------------------------
// 1. Data Model
// -----------------------------------------------------
class BudgetData {
  final double income;
  final double rent;
  final double food; 
  final double transport;
  final double other;

  BudgetData({
    required this.income,
    required this.rent,
    required this.food,
    required this.transport,
    required this.other,
  });

  double get remainingBalance {
    final totalExpenses = rent + food + transport + other;
    return income - totalExpenses;
  }
}

// -----------------------------------------------------
// 2. Main App Setup and Routing
// -----------------------------------------------------
void main() {
  runApp(const BudgetApp());
}

class BudgetApp extends StatelessWidget {
  const BudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monthly Budget Manager',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF00BFA5),
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: InputScreen.routeName, // Start on the Input Screen
      routes: {
        InputScreen.routeName: (context) => const InputScreen(),
        ResultScreen.routeName: (context) => const ResultScreen(), 
      },
    );
  }
}

// -----------------------------------------------------
// 3. Screen 1: Input Screen (Stateful Form)
// -----------------------------------------------------
class InputScreen extends StatefulWidget {
  static const routeName = '/';
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();
  // Controllers
  final _incomeController = TextEditingController();
  final _rentController = TextEditingController();
  final _foodController = TextEditingController();
  final _transportController = TextEditingController();
  final _otherController = TextEditingController();

  // Validation function
  String? _validatePositiveNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) return '$fieldName cannot be empty.';
    final number = double.tryParse(value);
    if (number == null || number < 0) return 'Please enter a valid positive number.';
    return null;
  }

  void _submitDataAndNavigate() {
    if (_formKey.currentState!.validate()) {
      // Create the BudgetData object
      final data = BudgetData(
        income: double.tryParse(_incomeController.text) ?? 0,
        rent: double.tryParse(_rentController.text) ?? 0,
        food: double.tryParse(_foodController.text) ?? 0,
        transport: double.tryParse(_transportController.text) ?? 0,
        other: double.tryParse(_otherController.text) ?? 0,
      );

      // Navigate, passing the data as arguments
      Navigator.pushNamed(
        context,
        ResultScreen.routeName,
        arguments: data,
      );
    }
  }

  @override
  void dispose() {
    _incomeController.dispose();
    _rentController.dispose();
    _foodController.dispose();
    _transportController.dispose();
    _otherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Monthly Budget Input')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(controller: _incomeController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Monthly Income', border: OutlineInputBorder()), validator: (value) => _validatePositiveNumber(value, 'Monthly Income')),
              const SizedBox(height: 16),
              TextFormField(controller: _rentController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Rent / EMI', border: OutlineInputBorder()), validator: (value) => _validatePositiveNumber(value, 'Rent/EMI')),
              const SizedBox(height: 16),
              TextFormField(controller: _foodController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Food/Grocery Expenses', border: OutlineInputBorder()), validator: (value) => _validatePositiveNumber(value, 'Food/Grocery Expenses')),
              const SizedBox(height: 16),
              TextFormField(controller: _transportController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Transport Expenses', border: OutlineInputBorder()), validator: (value) => _validatePositiveNumber(value, 'Transport Expenses')),
              const SizedBox(height: 16),
              TextFormField(controller: _otherController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Other Expenses', border: OutlineInputBorder()), validator: (value) => _validatePositiveNumber(value, 'Other Expenses')),
              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: _submitDataAndNavigate,
                icon: const Icon(Icons.calculate),
                label: const Text('Calculate Balance', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------
// 4. Screen 2: Result Screen (Stateless Data Display)
// -----------------------------------------------------
class ResultScreen extends StatelessWidget {
  static const routeName = '/result';
  const ResultScreen({super.key});

  Widget _buildDetailRow(String title, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text('₹${amount.toStringAsFixed(2)}', style: TextStyle(fontSize: 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Receive data
    final data = ModalRoute.of(context)!.settings.arguments as BudgetData;
    
    final balance = data.remainingBalance;
    final isNegative = balance < 0;

    final Color balanceColor = isNegative ? Colors.red.shade700 : Colors.green.shade700;
    final String message = isNegative ? "⚠️ You are overspending!" : "✅ Budget is Healthy!";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget Summary'),
        backgroundColor: balanceColor, 
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // --- Remaining Balance Display ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: balanceColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: balanceColor, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(message, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: balanceColor)),
                  const Divider(height: 20),
                  Text('REMAINING BALANCE:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: balanceColor)),
                  Text('₹${balance.toStringAsFixed(2)}', 
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: balanceColor),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // --- Expense Breakdown ---
            const Text('Detailed Breakdown:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    _buildDetailRow('Monthly Income', data.income, isTotal: true),
                    const Divider(),
                    _buildDetailRow('Rent/EMI', data.rent),
                    _buildDetailRow('Food/Grocery Expenses', data.food),
                    _buildDetailRow('Transport Expenses', data.transport),
                    _buildDetailRow('Other Expenses', data.other),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // FAB uses pop to go back to the Input Screen
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pop(context); 
        },
        label: const Text('Recalculate'),
        icon: const Icon(Icons.arrow_back),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
    );
  }
}