import 'package:flutter/material.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy events
    final List<Map<String, String>> events = [
      {'title': 'Tech Fest', 'date': '28 March 2026'},
      {'title': 'Sports Day', 'date': '10 April 2026'},
      {'title': 'Guest Lecture', 'date': '15 April 2026'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
      ),
      body: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(event['title']!),
              subtitle: Text('Date: ${event['date']}'),
              leading: const Icon(Icons.event),
            ),
          );
        },
      ),
    );
  }
}