class Event {
  final String id;
  final String title;
  final String club;
  final DateTime dateTime;
  final String venue;
  final String description;

  Event({
    required this.id,
    required this.title,
    required this.club,
    required this.dateTime,
    required this.venue,
    required this.description,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'club': club,
        'dateTime': dateTime.toIso8601String(),
        'venue': venue,
        'description': description,
      };

  factory Event.fromJson(Map<String, dynamic> json) => Event(
        id: json['id'] as String,
        title: json['title'] as String,
        club: json['club'] as String,
        dateTime: DateTime.parse(json['dateTime'] as String),
        venue: json['venue'] as String,
        description: json['description'] as String,
      );
}