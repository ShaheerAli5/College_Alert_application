import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import '../models/event.dart';

class Storage {
  static const _key = 'events_json';

  static Future<List<Event>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_key) ?? '[]';
    try {
      return Event.listFromJson(json);
    } catch (e) {
      return [];
    }
  }

  static Future<void> saveAll(List<Event> events) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, Event.listToJson(events));
  }

  static Future<void> add(Event e) async {
    final list = await getAll();
    list.add(e);
    await saveAll(list);
  }

  static Future<void> remove(int id) async {
    final list = await getAll();
    list.removeWhere((e) => e.id == id);
    await saveAll(list);
  }

  static Future<int> nextId() async {
    final list = await getAll();
    final max = list.isEmpty
        ? 0
        : list.map((e) => e.id).reduce((a, b) => a > b ? a : b);
    return max + 1;
  }
}
