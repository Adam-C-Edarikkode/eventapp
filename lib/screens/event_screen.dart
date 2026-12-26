import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/dummy_events.dart';
import '../models/event.dart';
import '../widgets/event_card.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  String searchQuery = '';
  String? selectedClub;
  DateTime? selectedDate;

  final TextEditingController searchController =
      TextEditingController();

  final List<String> clubs = [
    'All Clubs',
    'Tech Club',
    'Arts Club',
    'Sports Club',
  ];

  List<Event> get filteredEvents {
    final now = DateTime.now();

    return dummyEvents.where((event) {
      final isUpcoming = event.dateTime.isAfter(now);

      final matchesClub = selectedClub == null ||
          event.club == selectedClub;

      final matchesSearch =
          event.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          event.club.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesDate = selectedDate == null ||
          (event.dateTime.year == selectedDate!.year &&
              event.dateTime.month == selectedDate!.month &&
              event.dateTime.day == selectedDate!.day);

      return isUpcoming &&
          matchesClub &&
          matchesSearch &&
          matchesDate;
    }).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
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
      ),

      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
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

          // Club filters
          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: clubs.map((club) {
                final selected = selectedClub == club ||
                    (club == 'All Clubs' && selectedClub == null);

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(club),
                    selected: selected,
                    onSelected: (_) {
                      setState(() {
                        selectedClub =
                            club == 'All Clubs' ? null : club;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          // Date filter
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: Row(
              children: [
                OutlinedButton.icon(
                  onPressed: pickDate,
                  icon: const Icon(Icons.calendar_month),
                  label: Text(
                    selectedDate == null
                        ? 'Select Date'
                        : DateFormat('dd MMM yyyy').format(selectedDate!),
                  ),
                ),

                if (selectedDate != null)
                  IconButton(
                    onPressed: () {
                      setState(() {
                        selectedDate = null;
                      });
                    },
                    icon: const Icon(Icons.close),
                    tooltip: 'Clear date filter',
                  ),
              ],
            ),
          ),

          // Event count
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: Row(
              children: [
                Text(
                  'Upcoming Events',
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
                        Icon(
                          Icons.event_busy,
                          size: 60,
                          color: Colors.grey,
                        ),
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
                : ListView.builder(
                    itemCount: events.length,
                    itemBuilder: (context, index) {
                      return EventCard(
                        event: events[index],
                        onTap: () {
                          // Event detail navigation will be added later.
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}