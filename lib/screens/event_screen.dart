import 'package:eventapp/screens/add_event_screen.dart';
import 'package:eventapp/screens/event_detail_screen.dart';
import 'package:eventapp/screens/saved_events_screen.dart';
import 'package:eventapp/widgets/filter_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../data/dummy_events.dart';
import '../models/event.dart';
import '../widgets/event_card.dart';
import '../providers/event_provider.dart';

bool isToday(DateTime eventDate) {
  final today = DateTime.now();

  return today.year == eventDate.year &&
      today.month == eventDate.month &&
      today.day == eventDate.day;
}

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  String searchQuery = '';
  String? selectedClub;
  DateTime? selectedDate;

  final TextEditingController searchController = TextEditingController();

    List<String>  clubs = [
      'All Clubs',
      ...dummyEvents
          .map((event) => event.club)
          .where((club) => club.isNotEmpty)
          .toSet()
          .toList()
        ..sort(),
    ];

  int selectedIndex = 0;
  int isfiltered = 0;

  List<Event> get filteredEvents {
    final now = DateTime.now();
    final allEvents = context.watch<EventProvider>().allEvents;

    return allEvents.where((event) {
      final isUpcoming = event.dateTime.isAfter(now) || isToday(event.dateTime);

      final matchesTab = selectedIndex == 0 ? isUpcoming : !isUpcoming;

      final matchesClub = selectedClub == null || event.club == selectedClub;

      final matchesSearch =
          event.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          event.club.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesDate =
          selectedDate == null ||
          (event.dateTime.year == selectedDate!.year &&
              event.dateTime.month == selectedDate!.month &&
              event.dateTime.day == selectedDate!.day);

      return matchesTab && matchesClub && matchesSearch && matchesDate;
    }).toList()..sort(
      (a, b) => selectedIndex == 0
          ? a.dateTime.compareTo(b.dateTime)
          : b.dateTime.compareTo(a.dateTime),
    );
  }

  void openFilter() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      builder: (context) => FilterBottomSheet(
        selectedClub: selectedClub,
        selectedDate: selectedDate,
        selectedIndex: selectedIndex,
      ),
    );

    if (result != null) {
      setState(() {
        selectedClub = result['club'];
        selectedDate = result['date'];
        selectedIndex = result['index'];
        isfiltered = 1;
      });
    }
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final events = filteredEvents;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Campus Events',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddEventScreen()),
              );
            },
            icon: const Icon(Icons.add),
            tooltip: 'Add Event',
          ),
          IconButton(
            onPressed: () => {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SavedEventsScreen()),
              ),
            },
            icon: Icon(Icons.bookmark),
          ),
        ],
      ),
      /* bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
            selectedDate = null;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.upcoming),
            label: 'Upcoming',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Past',
          ),
        ],
      ), */
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsetsGeometry.fromLTRB(16, 16, 16, 16),
            child: TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search events...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();
                          setState(() {
                            searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsetsGeometry.fromLTRB(8, 8, 8, 8),
                  child: Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: openFilter,
                
                        icon: const Icon(Icons.filter_alt_outlined),
                        label: Text('Filter'),
                      ),
                
                      if (isfiltered == 1)
                        IconButton(
                          onPressed: () {
                            setState(() {
                              selectedClub = null;
                              selectedDate = null;
                              selectedIndex = 0;
                              isfiltered = 0;
                            });
                          },
                          icon: const Icon(Icons.close),
                          tooltip: 'Clear filter',
                        ),
                    ],
                  ),
                ),
            
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: SegmentedButton<int>(
                      segments: const [
                        ButtonSegment(
                          value: 0,
                          label: Text('Upcoming'),
                          icon: Icon(Icons.upcoming),
                        ),
                        ButtonSegment(
                          value: 1,
                          label: Text('Past'),
                          icon: Icon(Icons.history),
                        ),
                      ],
                      selected: {selectedIndex},
                      onSelectionChanged: (Set<int> selection) {
                        setState(() {
                          selectedIndex = selection.first;
                        });
                      },
                    ),
                ),
              ],
            ),
          ),

          

          // Event count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                selectedIndex == 0 ?
                Text(
                  'Upcoming Events',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ) : 
                Text(
                  'Past Events',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text('${events.length} events'),
              ],
            ),
          ),

          // Event list
          Expanded(
            child: events.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.event_busy, size: 60, color: Colors.grey),
                        SizedBox(height: 12),
                        Text(
                          'No events found',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Try changing your search or filters.',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : EventList(events: events),
          ),
        ],
      ),
    );
  }
}

class EventList extends StatelessWidget {
  final List<Event> events;

  const EventList({required this.events, super.key});

  Map<DateTime, List<Event>> groupEventsByDate(List<Event> events) {
  final Map<DateTime, List<Event>> grouped = {};

  for (final event in events) {
    final date = DateTime(
      event.dateTime.year,
      event.dateTime.month,
      event.dateTime.day,
    );

    grouped.putIfAbsent(date, () => []).add(event);
  }

  return grouped;
}

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EventProvider>();
     final groupedEvents = groupEventsByDate(events);
final dates = groupedEvents.keys.toList()..sort();

return ListView.builder(
  itemCount: dates.length,
  itemBuilder: (context, index) {
    final date = dates[index];
    final dayEvents = groupedEvents[date]!;

    final today = DateTime.now();
    final tomorrow = DateTime.now().add(const Duration(days: 1));

    String header;

    if (date.year == today.year &&
        date.month == today.month &&
        date.day == today.day) {
      header = 'Today';
    } else if (date.year == tomorrow.year &&
        date.month == tomorrow.month &&
        date.day == tomorrow.day) {
      header = 'Tomorrow';
    }else {
      header = '${date.day}/${date.month}/${date.year}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Text(
            header,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        ...dayEvents.map((event) {
          return EventCard(
            event: event,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EventDetailScreen(event: event),
                ),
              );
            },
            onSave: () {
              provider.toggleSave(event.id);
            },
            isSaved: provider.isSaved(event.id),
          );
        }),
      ],
    );
  },
);
  }
}
