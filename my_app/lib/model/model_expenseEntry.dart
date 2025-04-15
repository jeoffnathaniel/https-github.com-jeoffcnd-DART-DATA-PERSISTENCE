
import 'dart:convert';

class Expense {
  final String name;
  final String description;
  final String category;
  final double amount;

  Expense(
    {required this.name, 
    required this.description, 
    required this.category, 
    required this.amount});


    factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      name: json['name'],
      description: json['description'],
      category: json['category'],
      amount: (json['amount'] as num).toDouble()
    );
  }

  static List<Expense> fromJsonArray(String jsonData) {
    final Iterable<dynamic> data = jsonDecode(jsonData);
    return data.map<Expense>((dynamic d) => Expense.fromJson(d)).toList();
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'category': category,
      'amount': amount,
    };
  }
}
