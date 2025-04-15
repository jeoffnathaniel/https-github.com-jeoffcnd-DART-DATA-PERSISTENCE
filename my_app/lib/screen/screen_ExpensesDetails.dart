import 'package:flutter/material.dart';
import 'package:my_app/model/model_expenseEntry.dart'; 

class ExpenseEntryDetailsScreen extends StatelessWidget {
  final Expense entry;

  const ExpenseEntryDetailsScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Expense Entry Details",
          style: TextStyle(
              fontFamily: 'MyCustomFont2',
              fontSize: 30,
              fontWeight: FontWeight.bold,
              wordSpacing: 10,
              letterSpacing: 2,
              color: Color.fromARGB(255, 172, 122, 210)),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color.fromARGB(255, 172, 122, 210)),
              child: Text(
                'Expense Tracker',
                style: TextStyle(color: Colors.white, fontSize: 24, fontFamily: 'MyCustomFamily2'),
              ),
            ),
            ListTile(
              title: const Text('Expense Entries'),
              onTap: () {
                Navigator.pushNamed(context, '/entries');
              },
            ),
            ListTile(
              title: const Text('Add Expense'),
              onTap: () {
                Navigator.pushNamed(context, '/tracker');
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              // Display the name and description of the expense
              entry.name.isNotEmpty ? '${entry.name} - ${entry.description}' : entry.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                wordSpacing: 5,
                letterSpacing: 2,
                color: Color.fromARGB(255, 172, 122, 210),
              ),
            ),
            const SizedBox(height: 12),

            Text("- Amount: \$${entry.amount.toStringAsFixed(2)}", style: const TextStyle(
              fontSize: 15,
              wordSpacing: 5,
              letterSpacing: 2,
              color: Color.fromARGB(255, 172, 122, 210),
            )),

            Text("- Category: ${entry.category}", style: const TextStyle(
              fontSize: 15,
              wordSpacing: 5,
              letterSpacing: 2,
              color: Color.fromARGB(255, 172, 122, 210),
            )),

            const SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/tracker');
                },
                child: const Text(
                  "Add More Entries",
                  style: TextStyle(
                    fontSize: 15,
                    wordSpacing: 5,
                    letterSpacing: 2,
                    color: Color.fromARGB(255, 172, 122, 210),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
