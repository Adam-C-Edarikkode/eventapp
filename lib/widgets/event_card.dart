import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/event.dart';

bool isToday(DateTime eventDate) {
  final today = DateTime.now();

  return today.year == eventDate.year &&
      today.month == eventDate.month &&
      today.day == eventDate.day;
}

class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback? onTap;
  final bool isSaved;
  final VoidCallback? onSave;

  const EventCard({
    super.key,
    required this.event,
    this.onTap,
    this.isSaved = false,
    this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('dd MMM yyyy').format(event.dateTime);
    final time = DateFormat('hh:mm a').format(event.dateTime);

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      // color: Color.fromARGB(255, 255, 255, 255),
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          /* decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: isToday(event.dateTime) ? [
        Color.fromARGB(255, 4, 153, 252),
        Color(0xFF3B82F6),
      ]:[
        Color.fromARGB(255, 246, 245, 248),
        Color.fromARGB(255, 246, 247, 249),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(12),
  ), */
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isToday(event.dateTime)) Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF7C5CFC),
                        Color(0xFF3B82F6),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsetsGeometry.fromLTRB(8, 2, 8, 2),
                    child: Text(
                      'HAPPENING TODAY',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        event.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: onSave,
                      icon: Icon(
                        isSaved
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                        color: isSaved ? Colors.deepPurple : null,
                      ),
                    ),
                  ],
                ),
            
                const SizedBox(height: 4),
            
                Text(
                  event.club,
                  style: TextStyle(
                    color: Colors.deepPurple.shade400,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            
                const SizedBox(height: 14),
            
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 16),
                    const SizedBox(width: 8),
                    Text(date),
                    const SizedBox(width: 20),
                    const Icon(Icons.access_time, size: 16),
                    const SizedBox(width: 8),
                    Text(time),
                  ],
                ),
            
                const SizedBox(height: 10),
            
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        event.venue,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}