import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_app/model/model_moodEntry.dart';
import 'package:my_app/provider/provider_mood.dart';
import 'package:intl/intl.dart';




// same exer (altered just a little bit)
void main() {
  runApp(MoodTrackerApp());
}

class MoodTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MoodTrackerScreen(),
    );
  }
}

class MoodTrackerScreen extends StatefulWidget {
  @override
  _MoodTrackerScreenState createState() => _MoodTrackerScreenState();
}

class _MoodTrackerScreenState extends State<MoodTrackerScreen> {
  final _key = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _nickname = TextEditingController();
  final TextEditingController _age = TextEditingController();

  // initialize the defaults
  bool _exerciseToday = true;
  String? _emotion = "Joy";
  double _emotionIntensity = 5;
  String _weather = "Sunny";
  String? _summary;

  // for choices (_weathers and _emotions)
  static final List<String> _weathers = [
    "Sunny",
    "Rainy",
    "Stormy",
    "Hailing",
    "Snowy",
    "Cloudy",
    "Foggy",
    "Partly Cloudy"
  ];

  static final List<String> _emotions = [
    "Joy",
    "Disgust",
    "Anger",
    "Embarrassment",
    "Sadness",
    "Fear",
    "Anxiety",
    "Envy"
  ];

  // https://api.flutter.dev/flutter/dart-core/DateTime-class.html

  // chosen atm
  String chosenWeather = _weathers[0];
  String chosen_emotions = _emotions[0];

  void _saveForm() {
    if (_key.currentState!.validate()) {
      setState(() {
        _generateSummary();
      });

      final NewEntry = MoodEntry(
          name: _name.text,
          nickname: _nickname.text,
          age: int.parse(_age.text),
          exerciseToday: _exerciseToday,
          emotion: _emotion.toString(),
          emotionIntensity: _emotionIntensity,
          weather: _weather,
          dateTime: DateTime.now());

      Provider.of<MoodProvider>(context, listen: false).addMoodEntry(NewEntry);
      Navigator.pushNamed(context, '/entries');
      _resetForm();
    }
  }

  void _resetForm() {
    // for reset
    _key.currentState!.reset();

    setState(() {
      _name.clear(); // tanggal
      _nickname.clear(); // tanggal
      _age.clear(); // tanggal

      // defaults
      _exerciseToday = true;
      _emotion = "Joy";
      _emotionIntensity = 5;
      _weather = "Sunny";
      _summary = null;
      chosenWeather = _weathers[0];
      chosen_emotions = _emotions[0];
    });
  }

  void _generateSummary() {
    // generating summary
    String _summaryName = "Name: ${_name.text}\n";
    String _summaryAge = "Age: ${_age.text}\n";

    String? _summaryExerciseToday;
    bool checkExerciseToday = _exerciseToday;

    if (checkExerciseToday == true) {
      _summaryExerciseToday = "Exercise Today: Yes\n";
    }

    if (checkExerciseToday == false) {
      _summaryExerciseToday = "Exercise Today: No\n";
    }

    String _summaryEmotion = "Emotion: ${_emotion}\n";
    String _summaryEmotionIntensity =
        "Emotion Intensity: ${_emotionIntensity}\n";
    String _summaryWeather = "Weather: ${_weather}\n";

    String _summaryNickname = "";
    if (_nickname.text.isNotEmpty) {
      _summaryNickname = "Nickname: ${_nickname.text}\n";
    }

    // combine in one
    _summary = _summaryName +
        _summaryNickname +
        _summaryAge +
        _summaryExerciseToday! +
        _summaryEmotion +
        _summaryEmotionIntensity +
        _summaryWeather;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(
        "Mood Tracker",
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
                'Mood Tracker',
                style: TextStyle(color: Colors.white, fontSize: 24),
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10.0),
        child: Form(
          key: _key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _createTextInput("Name", _name, true),
              _createTextInput("Nickname", _nickname, false),
              Row(
                children: [
                  Expanded(child: _createAgeInput("Age", _age, true, true)),
                  _createExerciseSwitch(),
                ],
              ),
              _createChoiceEmotion(),
              _create_emotionslider(),
              _createWeather(),
              _createButtons(),
              _createSummary(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _create_emotionslider() {
    // https://blog.logrocket.com/flutter-slider-widgets-deep-dive-with-examples/
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            "How strong do you feel this emotion?",
            style: TextStyle(
                fontSize: 15,
                wordSpacing: 10,
                letterSpacing: 2,
                color: const Color.fromARGB(255, 172, 122, 210)),
          ),
        ),
        Slider(
          value: _emotionIntensity,
          min: 1,
          max: 10,
          divisions: 9,
          label: _emotionIntensity.toString(),
          onChanged: (value) {
            setState(() {
              _emotionIntensity = value;
            });
          },
        ),
      ],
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
            // https://stackoverflow.com/questions/51971860/flutter-textformfield-with-icon-on-container-with-height
            prefixIcon: Icon(Icons.auto_awesome,
                color: const Color.fromARGB(255, 172, 122, 210))),
        validator: validator,
      ),
    );
  }

  Widget _createAgeInput(String label, TextEditingController controller,
      bool isRequired, bool isNumber) {
    FormFieldValidator<String>? validator = null;
    if (isRequired) {
      validator = (value) {
        if (value == null || value.isEmpty) {
          return "$label is required";
        }
        final valueAge = int.tryParse(value);

        // https://medium.com/javarevisited/how-to-check-if-a-string-is-numeric-to-avoid-numberformatexception-f07950c47c61#:~:text=parseDouble(String%20str).,it'll%20throw%20an%20exception.
        if (valueAge == null) {
          return "$label must be a number";
        }
        if (valueAge <= 0) {
          return "$label must be greater than 0";
        }

        return null;
      };
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(),
            prefixIcon: Icon(
              Icons.auto_awesome,
              color: const Color.fromARGB(255, 172, 122, 210),
            )),

        validator: validator,
        // https://stackoverflow.com/questions/50123742/how-to-use-inputformatter-on-flutter-textfield
        // https://api.flutter.dev/flutter/services/FilteringTextInputFormatter-class.html
        // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }

  Widget _createSummary() {
    return Visibility(
      // https://medium.com/@simipam_/how-to-show-hide-widgets-programmatically-in-flutter-94673091fe4e
      visible: _summary != null, // if hindi null, do this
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

  Widget _createExerciseSwitch() {
    // dapat katabi to ng age by column
    return Row(
      // for the text and the button
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(padding: EdgeInsets.all(10.0)),
        Text("Exercise Today"),
        Switch(
          value: _exerciseToday,
          onChanged: (value) {
            setState(() {
              _exerciseToday = value;
            });
          },
        ),
      ],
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

  Widget _createWeather() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Weather Today",
          style: TextStyle(
              fontSize: 15,
              wordSpacing: 10,
              letterSpacing: 2,
              color: const Color.fromARGB(255, 172, 122, 210)),
        ),
        Row(
          children: [
            Expanded(
              child: DropdownButton(
                isExpanded: true,
                value: chosenWeather,
                items: _weathers.map((_weather) {
                  return DropdownMenuItem(
                      value: _weather, child: Text(_weather));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    chosenWeather = value.toString();
                    _weather = value.toString();
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _createRadioEmotion(String emotion) {
    return RadioListTile(
      title: Text(emotion),
      value: emotion,
      groupValue: _emotion,
      onChanged: (value) {
        setState(() => _emotion = value.toString());
      },    
    );
  }

  Widget _createChoiceEmotion() {
    return Column(
      // in one whole column there is a children that divides ung two separated choices ng _emotions

      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  _createRadioEmotion(_emotions[0]),
                  _createRadioEmotion(_emotions[1]),
                  _createRadioEmotion(_emotions[2]),
                  _createRadioEmotion(_emotions[3]),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  _createRadioEmotion(_emotions[4]),
                  _createRadioEmotion(_emotions[5]),
                  _createRadioEmotion(_emotions[6]),
                  _createRadioEmotion(_emotions[7]),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
