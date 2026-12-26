import '../models/event.dart';

final List<Event> dummyEvents = [
  Event(
    id: '1',
    title: 'Annual Hackathon',
    club: 'Tech Club',
    dateTime: DateTime(2027, 1, 15, 9, 0),
    venue: 'Main Auditorium',
    description: 'A 24-hour coding competition.',
  ),

  Event(
    id: '2',
    title: 'Photography Competition',
    club: 'Arts Club',
    dateTime: DateTime(2027, 1, 18, 10, 0),
    venue: 'College Gallery',
    description: 'Showcase your photography skills.',
  ),
];