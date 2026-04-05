import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/storage.dart';
import '../services/notification_service.dart';
import 'add_event_screen.dart';
import '../widgets/search_bar.dart';
import '../widgets/category_chips.dart';
import '../widgets/event_card.dart';
import '../widgets/bottom_nav.dart';
// local widgets
import 'calendar_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Event>> _future;
  String _search = '';
  String _selectedCategory = 'All';
  int _navIndex = 0;
  final List<String> _categories = ['All', 'Work', 'Personal', 'Urgent', 'General'];

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    // Avoid returning a Future from the setState callback.
    _future = Storage.getAll();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('College Alert'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: IndexedStack(
        index: _navIndex,
        children: [
          _buildHome(),
          const CalendarScreen(),
          const ProfileScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddEventScreen()));
          _reload();
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNav(currentIndex: _navIndex, onTap: (i) => setState(() => _navIndex = i)),
    );
  }

  Widget _buildHome() {
    return FutureBuilder<List<Event>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final all = snapshot.data ?? [];

        final filtered = all.where((e) {
          final matchesSearch = _search.isEmpty || e.title.toLowerCase().contains(_search.toLowerCase()) || e.description.toLowerCase().contains(_search.toLowerCase());
          final matchesCategory = _selectedCategory == 'All' || e.category == _selectedCategory || (e.category.isEmpty && _selectedCategory == 'General');
          return matchesSearch && matchesCategory;
        }).toList();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Hello, User 👋', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                      SizedBox(height: 4),
                      Text('Your events for today', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  CircleAvatar(backgroundColor: Theme.of(context).primaryColor, child: const Icon(Icons.person, color: Colors.white)),
                ],
              ),
              const SizedBox(height: 12),
              AppSearchBar(
                onChanged: (v) => setState(() => _search = v),
              ),
              const SizedBox(height: 12),
              CategoryChips(categories: _categories, selected: _selectedCategory, onSelected: (c) => setState(() => _selectedCategory = c)),
              const SizedBox(height: 12),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.event_available, size: 72, color: Colors.grey),
                            SizedBox(height: 12),
                            Text('No events found', style: TextStyle(fontSize: 18, color: Colors.grey)),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(top: 0),
                        itemCount: filtered.length,
                        itemBuilder: (context, i) {
                          final e = filtered[i];
                          return EventCard(
                            event: e,
                            onDelete: () async {
                              await NotificationService().cancel(e.id);
                              await Storage.remove(e.id);
                              _reload();
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
