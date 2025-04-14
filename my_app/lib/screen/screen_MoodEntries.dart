import 'package:flutter/material.dart';
import 'package:my_app/provider/provider_mood.dart';
import 'package:my_app/screen/screen_MoodDetails.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class MoodEntriesScreen extends StatelessWidget {
  const MoodEntriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final moodProvider = Provider.of<MoodProvider>(context);
    final entries = moodProvider.moodEntries;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Mood Entries",
          style: TextStyle(
              fontFamily: 'MyCustomFont2',
              fontSize: 30,
              fontWeight: FontWeight.bold,
              wordSpacing: 10,
              letterSpacing: 2,
              color: const Color.fromARGB(255, 172, 122, 210)),
        ),
      ),

      // drawer for the mood tracker and mood entries
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 172, 122, 210)),
              child: Text(
                'Mood Tracker',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            // container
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

      body: entries.isEmpty // if empty pa
          // yes
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "No entries, try adding some.",
                    style: TextStyle(
                        fontSize: 15,
                        wordSpacing: 10,
                        letterSpacing: 2,
                        color: const Color.fromARGB(255, 172, 122, 210)),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/tracker');
                    },
                    child: const Text(
                      "Add Mood Entry",
                      style: TextStyle(
                          fontSize: 15,
                          wordSpacing: 10,
                          letterSpacing: 2,
                          color: const Color.fromARGB(255, 172, 122, 210)),
                    ),
                  ),
                ],
              ),
            )

            // no
          : 
          
          Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: entries.length,
                    itemBuilder: (context, i) {
                      final entry = entries[i];

                      return Card(
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20.0)),
                          side: BorderSide(
                              color: Color.fromARGB(255, 186, 130, 232)),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 5),
                              Text(
                                "Name: ${entry.name}",
                                style: TextStyle(
                                    fontSize: 20,
                                    wordSpacing: 10,
                                    letterSpacing: 2,
                                    color: const Color.fromARGB(
                                        255, 172, 122, 210)),
                              ),
                              // input DATE AND TIME
                              const SizedBox(height: 10),
                              Text('${entry.dateTime}', style: TextStyle(
                                  fontSize: 12,
                                  wordSpacing: 15,
                                  letterSpacing: 2,
                                  color: const Color.fromARGB(255, 172, 122, 210)
                              ) ,),
                                const SizedBox(height: 10),

                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          MoodEntryDetailsScreen(entry: entry),
                                    ),
                                  );
                                },
                                child: const Text(
                                  "View Details",
                                  style: TextStyle(
                                      fontSize: 12,
                                      wordSpacing: 5,
                                      letterSpacing: 2,
                                      color: const Color.fromARGB(
                                          255, 172, 122, 210)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                
                const SizedBox(height: 10),
                
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/tracker');
                  },

                  child: const Text(
                    "Add more entries",
                    style: TextStyle(
                        fontSize: 15,
                        wordSpacing: 5,
                        letterSpacing: 2,
                        color: const Color.fromARGB(255, 172, 122, 210)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
    );
  }
}
