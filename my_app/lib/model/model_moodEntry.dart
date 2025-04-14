class MoodEntry {
  final String name;
  final String nickname;
  final int age;
  final bool exerciseToday;
  final String emotion;
  final double emotionIntensity;
  final String weather;
  final DateTime dateTime;

  MoodEntry(
      {required this.name,
      required this.nickname,
      required this.age,
      required this.exerciseToday,
      required this.emotion,
      required this.emotionIntensity,
      required this.weather,
      required this.dateTime});
}
