import "../models/event.dart";
import '../data/dummy_events.dart';
import 'package:flutter/foundation.dart';

class EventProvider extends ChangeNotifier {
  final List<Event> _events = dummyEvents;

  final Set<String> _savedEventIds = {};

  String? selectedClub;
  DateTime? selectedDate;

  List<Event> get upcomingEvents {
    return _events.where((event) {
      return event.dateTime.isAfter(DateTime.now());
    }).toList();
  }

  List<Event> get savedEvents {
    return _events.where((event) {
      return _savedEventIds.contains(event.id);
    }).toList();
  }

  void toggleSave(String id) {
    if (_savedEventIds.contains(id)) {
      _savedEventIds.remove(id);
    } else {
      _savedEventIds.add(id);
    }

    notifyListeners();
  }

  bool isSaved(String id) {
    return _savedEventIds.contains(id);
  }
}
