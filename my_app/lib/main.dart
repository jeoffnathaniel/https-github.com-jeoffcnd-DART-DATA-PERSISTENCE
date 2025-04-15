import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:my_app/firebase_options.dart'; 
import 'package:my_app/provider/provider_mood.dart';
import 'package:my_app/screen/screen_ExpensesEntries.dart';
import 'package:my_app/screen/screen_ExpensesTracker.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ExpenseProvider()),
      ],
      child: ExpenseTrackerApp(),
    ),
  );
}

class ExpenseTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/entries',
      routes: {
        '/entries': (context) => ExpenseEntriesScreen(),
        '/tracker': (context) => ExpenseTrackerScreen(),
      },
    );
  }
}
