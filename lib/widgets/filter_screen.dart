import 'package:eventapp/data/dummy_events.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FilterBottomSheet extends StatefulWidget {
  final String? selectedClub;
  final DateTime? selectedDate;
  final int selectedIndex;

  const FilterBottomSheet({
    super.key,
    required this.selectedClub,
    required this.selectedDate,
    required this.selectedIndex,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late String? selectedClub;
  late DateTime? selectedDate;
  late int selectedIndex;

  List<String>  clubs = [
    'All Clubs',
    ...dummyEvents
        .map((event) => event.club)
        .where((club) => club.isNotEmpty)
        .toSet()
        .toList()
      ..sort(),
  ];
  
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
  void initState() {
    super.initState();

    selectedClub = widget.selectedClub;
    selectedDate = widget.selectedDate;
    selectedIndex = widget.selectedIndex;
  }

  void applyFilters() {
    Navigator.pop(context, {
      'club': selectedClub,
      'date': selectedDate,
      'index': selectedIndex,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Your club FilterChips
           SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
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
                
              ],
            ),
          ),
          // Your date filter
          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: clubs.map((club) {
                final selected =
                    selectedClub == club ||
                    (club == 'All Clubs' && selectedClub == null);

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(club),
                    selected: selected,
                    onSelected: (_) {
                      setState(() {
                        selectedClub = club == 'All Clubs' ? null : club;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          // Your Upcoming/Past SegmentedButton

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: applyFilters,
              child: const Text('Apply Filters'),
            ),
          ),
        ],
      ),
    );
  }
}