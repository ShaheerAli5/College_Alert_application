import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/event.dart';
import '../services/storage.dart';
import '../services/notification_service.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({Key? key}) : super(key: key);

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  DateTime? _selected;

  bool get _canSave => _titleCtrl.text.trim().isNotEmpty && _selected != null;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
      builder: (context, child) => child!,
    );
    if (date == null) return;
    final time =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (time == null) return;
    setState(() {
      _selected =
          DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  Future<void> _save() async {
    final title = _titleCtrl.text.trim();
    final desc = _descCtrl.text.trim();
    if (title.isEmpty || _selected == null) return;
    final id = await Storage.nextId();
    final event =
        Event(id: id, title: title, description: desc, time: _selected!);
    await Storage.add(event);
    await NotificationService().scheduleNotification(
        id, title, desc.isEmpty ? 'Campus event' : desc, _selected!);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('EEE, MMM d h:mm a');
    return Scaffold(
      appBar: AppBar(title: const Text('Add Event')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(children: [
                  TextField(
                      controller: _titleCtrl,
                      decoration: const InputDecoration(labelText: 'Title')),
                  const SizedBox(height: 8),
                  TextField(
                      controller: _descCtrl,
                      decoration:
                          const InputDecoration(labelText: 'Description'),
                      minLines: 2,
                      maxLines: 4),
                ]),
              ),
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: _selected == null
                    ? const Text('Pick date & time',
                        style: TextStyle(color: Colors.grey))
                    : Chip(label: Text(df.format(_selected!))),
              ),
              OutlinedButton.icon(
                  onPressed: _pickDateTime,
                  icon: const Icon(Icons.schedule),
                  label: const Text('Pick'))
            ]),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _canSave ? _save : null,
              child: const Text('Save'),
            )
          ],
        ),
      ),
    );
  }
}
