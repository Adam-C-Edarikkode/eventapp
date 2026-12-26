import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/event_provider.dart';
import '../widgets/event_card.dart';

class SavedEventsScreen extends StatelessWidget {
  const SavedEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EventProvider>();
    final savedEvents = provider.savedEvents;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Saved Events',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: savedEvents.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.bookmark_border,
                      size: 75,
                      color: Colors.grey.shade400,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'No Saved Events',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'You haven\'t saved any events yet.\n'
                      'Explore events and bookmark the ones\n'
                      'you are interested in.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            )

          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    '${savedEvents.length} Saved Events',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: savedEvents.length,
                    itemBuilder: (context, index) {
                      final event = savedEvents[index];

                      return EventCard(
                        event: event,
                        isSaved: true,

                        onSave: () {
                          provider.toggleSave(event.id);
                        },

                        onTap: () {
                          // Event details navigation will be added later.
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