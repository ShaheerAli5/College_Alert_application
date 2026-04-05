import 'package:flutter/material.dart';
import '../models/event.dart';

class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  const EventCard({Key? key, required this.event, this.onDelete, this.onTap})
      : super(key: key);

  Color _priorityColor(String p) {
    switch (p) {
      case 'high':
        return Colors.redAccent;
      case 'medium':
        return Colors.orangeAccent;
      default:
        return Colors.greenAccent.shade400;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _priorityColor(event.priority);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        onTap: onTap,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Text(
              event.title.isNotEmpty ? event.title[0].toUpperCase() : '?',
              style: const TextStyle(color: Colors.black87)),
        ),
        title: Text(event.title,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${event.time.toLocal()}'.split('.').first,
                style: const TextStyle(fontSize: 12)),
            if (event.location.isNotEmpty)
              Text(event.location, style: const TextStyle(fontSize: 12)),
          ],
        ),
        trailing: IconButton(
            icon: Icon(Icons.delete, color: Colors.redAccent.shade200),
            onPressed: onDelete),
      ),
    );
  }
}
