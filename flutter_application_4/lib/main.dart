import 'package:flutter/material.dart';

void main() {
  runApp(const BudgetApp());
}

class BudgetApp extends StatelessWidget {
  const BudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grocery Budget Calculator',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const BudgetCalculatorScreen(),
    );
  }
}

// -----------------------------------------------------
// 1. StatefulWidget Class (The Widget Blueprint)
// -----------------------------------------------------
class BudgetCalculatorScreen extends StatefulWidget {
  const BudgetCalculatorScreen({super.key});

  @override
  State<BudgetCalculatorScreen> createState() => _BudgetCalculatorScreenState();
}

// -----------------------------------------------------
// 2. State Class (Manages Data and UI Rebuilds)
// -----------------------------------------------------
class _BudgetCalculatorScreenState extends State<BudgetCalculatorScreen> {
  // GlobalKey to access the Form's validation and state
  final _formKey = GlobalKey<FormState>();

  // Controllers to read input values from the TextFormFields
  final _incomeController = TextEditingController();
  final _rentController = TextEditingController();
  final _foodController = TextEditingController();
  final _transportController = TextEditingController();
  final _otherController = TextEditingController();

  // State variables for the result display
  double _remainingBalance = 0.0;
  String _resultMessage = 'Enter your budget details above.';
  Color _resultColor = Colors.grey;

  // Function to define standard form decoration
  InputDecoration _buildInputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      prefixIcon: const Icon(Icons.currency_exchange),
    );
  }

  // Function to validate that input is a positive number
  String? _validatePositiveNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName cannot be empty.';
    }
    final number = double.tryParse(value);
    if (number == null) {
      return 'Please enter a valid number.';
    }
    if (number < 0) {
      return '$fieldName must be a positive number.';
    }
    return null; // Input is valid
  }

  // Core logic to calculate and update the state
  void _calculateBalance() {
    // Trigger form validation using the GlobalKey
    if (_formKey.currentState!.validate()) {
      // 1. Read values from controllers and parse to double
      final income = double.tryParse(_incomeController.text) ?? 0;
      final rent = double.tryParse(_rentController.text) ?? 0;
      final food = double.tryParse(_foodController.text) ?? 0;
      final transport = double.tryParse(_transportController.text) ?? 0;
      final other = double.tryParse(_otherController.text) ?? 0;

      // 2. Calculate Remaining Balance
      final totalExpenses = rent + food + transport + other;
      final balance = income - totalExpenses;

      // 3. Update the UI state using setState()
      setState(() {
        _remainingBalance = balance;
        if (balance < 0) {
          _resultColor = Colors.red.shade700;
          _resultMessage = 'You are overspending! Total Expenses exceed Income.';
        } else {
          _resultColor = Colors.green.shade700;
          _resultMessage = 'Budget is Healthy. You have a positive balance.';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Monthly Grocery Budget Planner'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        // Form widget to group and validate input fields
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // ------------------- INPUT FIELDS -------------------

              // 1. Monthly Income (Must be Positive)
              TextFormField(
                controller: _incomeController,
                keyboardType: TextInputType.number,
                decoration: _buildInputDecoration('Monthly Income'),
                validator: (value) => _validatePositiveNumber(value, 'Monthly Income'),
              ),
              const SizedBox(height: 16),

              // 2. Rent/EMI
              TextFormField(
                controller: _rentController,
                keyboardType: TextInputType.number,
                decoration: _buildInputDecoration('Rent / EMI'),
                validator: (value) => _validatePositiveNumber(value, 'Rent/EMI'),
              ),
              const SizedBox(height: 16),

              // 3. Food Expenses (This is your grocery focus)
              TextFormField(
                controller: _foodController,
                keyboardType: TextInputType.number,
                decoration: _buildInputDecoration('Food/Grocery Expenses'),
                validator: (value) => _validatePositiveNumber(value, 'Food/Grocery Expenses'),
              ),
              const SizedBox(height: 16),

              // 4. Transport Expenses
              TextFormField(
                controller: _transportController,
                keyboardType: TextInputType.number,
                decoration: _buildInputDecoration('Transport Expenses'),
                validator: (value) => _validatePositiveNumber(value, 'Transport Expenses'),
              ),
              const SizedBox(height: 16),

              // 5. Other Expenses
              TextFormField(
                controller: _otherController,
                keyboardType: TextInputType.number,
                decoration: _buildInputDecoration('Other Expenses'),
                validator: (value) => _validatePositiveNumber(value, 'Other Expenses'),
              ),
              const SizedBox(height: 30),

              // ------------------- CALCULATE BUTTON -------------------
              ElevatedButton.icon(
                onPressed: _calculateBalance,
                icon: const Icon(Icons.calculate),
                label: const Text('Calculate Balance', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 40),

              // ------------------- RESULT DISPLAY -------------------
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _resultColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _resultColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Remaining Balance:',
                      style: TextStyle(fontSize: 18, color: _resultColor),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '₹${_remainingBalance.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: _resultColor,
                      ),
                    ),
                    const Divider(height: 25),
                    Text(
                      _resultMessage,
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: _resultColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}