import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/event.dart';

class StorageService {
  static const String _savedEventsKey = 'saved_events';
  static const String _customEventsKey = 'custom_events';

  Future<List<String>> getSavedEvents() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(_savedEventsKey) ?? [];
  }

  Future<void> saveEvents(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(_savedEventsKey, ids);
  }

  Future<List<Event>> getCustomEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = prefs.getStringList(_customEventsKey) ?? [];
    return encoded
        .map((item) => Event.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveCustomEvents(List<Event> events) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = events.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_customEventsKey, encoded);
  }
}
