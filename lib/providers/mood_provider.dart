import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/mood_entry.dart';

class MoodProvider extends ChangeNotifier {
  List<MoodEntry> _moodEntries = [];
  String _currentMood = '';

  List<MoodEntry> get moodEntries => _moodEntries;
  String get currentMood => _currentMood;

  MoodProvider() {
    _loadMoodData();
  }

  void _loadMoodData() {
    final box = Hive.box('moodBox');
    final entries = box.get('moodEntries', defaultValue: []);
    
    _moodEntries = (entries as List).map((e) {
      return MoodEntry(
        mood: e['mood'],
        timestamp: DateTime.parse(e['timestamp']),
        note: e['note'] ?? '',
      );
    }).toList();
    
    notifyListeners();
  }

  Future<void> addMoodEntry(String mood, {String note = ''}) async {
    final entry = MoodEntry(
      mood: mood,
      timestamp: DateTime.now(),
      note: note,
    );
    
    _moodEntries.insert(0, entry);
    _currentMood = mood;
    
    final box = Hive.box('moodBox');
    final entriesMap = _moodEntries.map((e) => {
      'mood': e.mood,
      'timestamp': e.timestamp.toIso8601String(),
      'note': e.note,
    }).toList();
    
    await box.put('moodEntries', entriesMap);
    notifyListeners();
  }

  List<MoodEntry> getTodayMoods() {
    final now = DateTime.now();
    return _moodEntries.where((entry) {
      return entry.timestamp.year == now.year &&
             entry.timestamp.month == now.month &&
             entry.timestamp.day == now.day;
    }).toList();
  }

  Map<String, int> getMoodStats() {
    Map<String, int> stats = {
      'happy': 0,
      'good': 0,
      'neutral': 0,
      'sad': 0,
      'anxious': 0,
    };

    for (var entry in _moodEntries) {
      if (stats.containsKey(entry.mood)) {
        stats[entry.mood] = stats[entry.mood]! + 1;
      }
    }

    return stats;
  }
}
