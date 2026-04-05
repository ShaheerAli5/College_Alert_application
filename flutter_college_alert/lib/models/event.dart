import 'dart:convert';

class Event {
  final int id;
  final String title;
  final String description;
  final DateTime time;
  final String category;
  final String location;
  final String priority; // 'low','medium','high'

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.time,
    this.category = 'General',
    this.location = '',
    this.priority = 'low',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'time': time.toIso8601String(),
        'category': category,
        'location': location,
        'priority': priority,
      };

  static Event fromJson(Map<String, dynamic> json) => Event(
        id: json['id'] as int,
        title: json['title'] as String,
        description: json['description'] as String,
        time: DateTime.parse(json['time'] as String),
        category: (json['category'] as String?) ?? 'General',
        location: (json['location'] as String?) ?? '',
        priority: (json['priority'] as String?) ?? 'low',
      );

  static List<Event> listFromJson(String jsonStr) {
    final List<dynamic> arr = json.decode(jsonStr);
    return arr.map((e) => Event.fromJson(e as Map<String, dynamic>)).toList();
  }

  static String listToJson(List<Event> list) =>
      json.encode(list.map((e) => e.toJson()).toList());
}
