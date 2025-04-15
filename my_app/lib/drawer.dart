import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color.fromARGB(255, 38, 164, 255)),
            child: 
               Text(
                "Expense Tracker",
                style: TextStyle(
                  fontSize: 20,
                  
                ),
              ),
            
          ),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text("Manage expense"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/');
            },
          ),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text("Expenses"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/view');
            },
          ),
        ],
      ),
    );
  }
}
