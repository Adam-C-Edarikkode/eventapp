import 'package:flutter/material.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(

        ),
        floatingActionButton:  FloatingActionButton(
        onPressed: () {
          /* Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddExpenseScreen(
                tripId: trip.id,
              ),
            ),
          ); */
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}