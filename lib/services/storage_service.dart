import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _savedEventsKey = 'saved_events';

  Future<List<String>> getSavedEvents() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(_savedEventsKey) ?? [];
  }

  Future<void> saveEvents(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(_savedEventsKey, ids);
  }
}