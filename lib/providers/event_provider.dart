import "../models/event.dart";
import '../data/dummy_events.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../services/storage_service.dart';



class EventProvider extends ChangeNotifier {
  final List<Event> _events = List.of(dummyEvents);
  final List<Event> _customEvents = [];

  final StorageService _storage = StorageService();

  final Set<String> _savedEventIds = {};

  bool _isLoading = true;

  bool get isLoading => _isLoading;

  List<Event> get allEvents => _events;

  List<Event> get savedEvents {
    return _events.where((event) {
      return _savedEventIds.contains(event.id);
    }).toList();
  }

  bool isSaved(String id) {
    return _savedEventIds.contains(id);
  }

  // Load saved events and custom events when app starts
  Future<void> loadSavedEvents() async {
    final savedIds = await _storage.getSavedEvents();
    final customEvents = await _storage.getCustomEvents();

    _savedEventIds
      ..clear()
      ..addAll(savedIds);

    _customEvents
      ..clear()
      ..addAll(customEvents);

    _events
      ..clear()
      ..addAll(dummyEvents)
      ..addAll(_customEvents);

    _isLoading = false;

    notifyListeners();
  }

  Future<void> addEvent(Event event) async {
    _customEvents.add(event);
    _events.add(event);
    notifyListeners();

    await _storage.saveCustomEvents(_customEvents);
  }

  // Save or unsave event
  Future<void> toggleSave(String id) async {
    if (_savedEventIds.contains(id)) {
      _savedEventIds.remove(id);
    } else {
      _savedEventIds.add(id);
    }

    notifyListeners();

    await _storage.saveEvents(_savedEventIds.toList());
  }
}
