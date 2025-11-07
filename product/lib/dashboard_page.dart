import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  // We need to accept the user's name
  final String name;

  const DashboardPage({Key? key, required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        // We don't include a back button by default since we used pushReplacement
        // If you want a "Logout" button, you'd add it here in the actions.
      ),
      body: Center(
        child: Text(
          'Welcome, $name',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}