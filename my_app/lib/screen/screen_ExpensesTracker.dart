  import 'package:flutter/material.dart';
  import 'package:my_app/model/model_expenseEntry.dart';
  import 'package:my_app/provider/provider_mood.dart';
  import 'package:provider/provider.dart';
  import 'package:intl/intl.dart';

  void main() {
    runApp(ExpenseTrackerApp());
  }

  class ExpenseTrackerApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ExpenseTrackerScreen(),
      );
    }
  }

  class ExpenseTrackerScreen extends StatefulWidget {
    @override
    _ExpenseTrackerScreenState createState() => _ExpenseTrackerScreenState();
  }

  class _ExpenseTrackerScreenState extends State<ExpenseTrackerScreen> {
    final _key = GlobalKey<FormState>();
    final _nameController = TextEditingController();
    final _descriptionController = TextEditingController();
    final _amountController = TextEditingController();
    String? _selectedCategory = null;

    final List<String> _categories = [
      'Bills', 'Transportation', 'Food', 'Utilities', 'Health', 'Entertainment', 'Miscellaneous'
    ];

    String? _summary;

    void _saveForm() {
      if (_key.currentState!.validate()) {
        setState(() {
          _generateSummary();
        });

        final newEntry = Expense(
          name: _nameController.text,
          description: _descriptionController.text,
          amount: double.parse(_amountController.text),
          category: _selectedCategory!,
        );

        
        Provider.of<ExpenseProvider>(context, listen: false).addExpenseEntry(newEntry);
        Navigator.pushNamed(context, '/entries');
        _resetForm();
      }
    }

    void _resetForm() {
      _key.currentState!.reset();
      setState(() {
        _nameController.clear();
        _descriptionController.clear();
        _amountController.clear();
        _selectedCategory = null;
        _summary = null;
      });
    }

    void _generateSummary() {
      _summary = "Name: ${_nameController.text}\n"
          "Description: ${_descriptionController.text}\n"
          "Amount: ${_amountController.text}\n"
          "Category: ${_selectedCategory}\n";
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
            title: Text(
          "Expense Tracker",
          style: TextStyle(
              fontFamily: 'MyCustomFont2',
              fontSize: 30,
              fontWeight: FontWeight.bold,
              wordSpacing: 10,
              letterSpacing: 2,
              color: const Color.fromARGB(255, 172, 122, 210)),
        )),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 172, 122, 210)),
                child: Text(
                  'Expense Tracker',
                  style: TextStyle(color: Colors.white, fontSize: 24),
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
        body: SingleChildScrollView(
          padding: EdgeInsets.all(10.0),
          child: Form(
            key: _key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _createTextInput("Name", _nameController, true),
                _createTextInput("Description", _descriptionController, false),
                _createAmountInput("Amount", _amountController, true),
                _createCategoryDropdown(),
                _createButtons(),
                _createSummary(),
              ],
            ),
          ),
        ),
      );
    }

    Widget _createTextInput(
        String label, TextEditingController controller, bool isRequired) {
      FormFieldValidator<String>? validator;

      if (isRequired) {
        validator = (value) {
          if (value == null || value.isEmpty) {
            return "$label is required";
          }
          return null;
        };
      } else {
        validator = null;
      }

      return Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
              labelText: label,
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.description,
                  color: const Color.fromARGB(255, 172, 122, 210))),
          validator: validator,
        ),
      );
    }

    Widget _createAmountInput(String label, TextEditingController controller,
        bool isRequired) {
      FormFieldValidator<String>? validator;

      if (isRequired) {
        validator = (value) {
          if (value == null || value.isEmpty) {
            return "$label is required";
          }
          final valueAmount = double.tryParse(value);

          if (valueAmount == null) {
            return "$label must be a valid number";
          }
          if (valueAmount <= 0) {
            return "$label must be greater than 0";
          }

          return null;
        };
      } else {
        validator = null;
      }

      return Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: TextFormField(
          controller: controller,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              labelText: label,
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.attach_money,
                  color: const Color.fromARGB(255, 172, 122, 210))),
          validator: validator,
        ),
      );
    }

    Widget _createCategoryDropdown() {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: DropdownButtonFormField<String>(
          value: _selectedCategory,
          decoration: InputDecoration(
            labelText: "Category",
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.category,
                color: const Color.fromARGB(255, 172, 122, 210)),
          ),
          items: _categories.map((category) {
            return DropdownMenuItem(
              value: category,
              child: Text(category),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedCategory = value;
            });
          },
          validator: (value) {
            if (value == null) {
              return "Category is required";
            }
            return null;
          },
        ),
      );
    }

    Widget _createButtons() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(
              onPressed: _saveForm,
              child: Text(
                "Save",
                style: TextStyle(
                    fontSize: 15,
                    wordSpacing: 5,
                    letterSpacing: 2,
                    color: const Color.fromARGB(255, 172, 122, 210)),
              )),
          ElevatedButton(
              onPressed: _resetForm,
              child: Text(
                "Reset",
                style: TextStyle(
                    fontSize: 15,
                    wordSpacing: 5,
                    letterSpacing: 2,
                    color: const Color.fromARGB(255, 172, 122, 210)),
              )),
        ],
      );
    }

    Widget _createSummary() {
      return Visibility(
        visible: _summary != null,
        child: Center(
          child: Text(
            "\n$_summary",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 172, 122, 210),
                fontSize: 20,
                fontStyle: FontStyle.italic),
          ),
        ),
      );
    }
  }
