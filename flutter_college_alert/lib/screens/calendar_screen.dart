import 'package:flutter/material.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.calendar_today, size: 80, color: Colors.grey),
          SizedBox(height: 12),
          Text('Calendar', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
          SizedBox(height: 6),
          Text('Your scheduled events will appear here', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
