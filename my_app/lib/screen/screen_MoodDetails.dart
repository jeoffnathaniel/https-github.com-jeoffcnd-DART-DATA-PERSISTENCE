import 'package:flutter/material.dart';
import 'package:my_app/model/model_moodEntry.dart';

class MoodEntryDetailsScreen extends StatelessWidget {
  final MoodEntry entry;

  const MoodEntryDetailsScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mood Entry Details", 
        style: TextStyle(
            fontFamily: 'MyCustomFont2',
            fontSize: 30,
            fontWeight: FontWeight.bold,
            wordSpacing: 10,
            letterSpacing: 2,
            color: const Color.fromARGB(255, 172, 122, 210)),),
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },

            icon: Icon(Icons.arrow_back), ),
      ),
      
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: const Color.fromARGB(255, 172, 122, 210)),
              child: Text(
                'Mood Tracker',
                style: TextStyle(color: Colors.white, fontSize: 24, fontFamily: 'MyCustomFamily2'),
              ),
            ),
            ListTile(
              title: const Text('Mood Entries'),
              onTap: () {
                Navigator.pushNamed(context, '/entries');
              },
            ),
            ListTile(
              title: const Text('Mood Tracker'),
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
              // true : false
              entry.nickname.isNotEmpty
                  ? '${entry.name} "${entry.nickname}"'
                  : entry.name,

              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  wordSpacing: 5,
                  letterSpacing: 2,
                  color: const Color.fromARGB(255, 172, 122, 210)),
            ),
            const SizedBox(height: 12),
            Text("- Age: ${entry.age}", style: TextStyle(
                  
                  fontSize: 15,
                  wordSpacing: 5,
                  letterSpacing: 2,
                  color: const Color.fromARGB(255, 172, 122, 210)),),
            Text("- Exercised Today: ${entry.exerciseToday ? "Yes" : "No"}", style: TextStyle(
                  
                  fontSize: 15,
                  wordSpacing: 5,
                  letterSpacing: 2,
                  color: const Color.fromARGB(255, 172, 122, 210)),),
            Text(
                "- Feelings: ${entry.emotion} (${entry.emotionIntensity.toString()}/10)", style: TextStyle(
                  
                  fontSize: 15,
                  wordSpacing: 5,
                  letterSpacing: 2,
                  color: const Color.fromARGB(255, 172, 122, 210)),),
            Text("- Weather: ${entry.weather}", style: TextStyle(
                  
                  fontSize: 15,
                  wordSpacing: 5,
                  letterSpacing: 2,
                  color: const Color.fromARGB(255, 172, 122, 210)),),
                  
            Text("- Time: ${entry.dateTime}", style: TextStyle(
                  
                  fontSize: 15,
                  wordSpacing: 5,
                  letterSpacing: 2,
                  color: const Color.fromARGB(255, 172, 122, 210)),),
            const SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/tracker');
                },
                child: const Text("Add More Entries", style: TextStyle(
                  
                  fontSize: 15,
                  wordSpacing: 5,
                  letterSpacing: 2,
                  color: const Color.fromARGB(255, 172, 122, 210)),),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
