import 'package:flutter/material.dart';

class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy assignments list
    final List<Map<String, String>> assignments = [
      {'title': 'Math Assignment 1', 'dueDate': '31 March 2026'},
      {'title': 'Physics Lab Report', 'dueDate': '5 April 2026'},
      {'title': 'CS Project', 'dueDate': '10 April 2026'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignments"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: assignments.length,
        itemBuilder: (context, index) {
          final assignment = assignments[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.assignment_turned_in),
              title: Text(assignment['title']!),
              subtitle: Text('Due: ${assignment['dueDate']}'),
            ),
          );
        },
      ),
    );
  }
}