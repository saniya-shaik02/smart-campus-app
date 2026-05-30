import 'package:flutter/material.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for demonstration
    final List<Map<String, dynamic>> attendanceData = [
      {'subject': 'Mathematics', 'present': 18, 'total': 20},
      {'subject': 'Physics', 'present': 15, 'total': 20},
      {'subject': 'Computer Science', 'present': 20, 'total': 22},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
      ),
      body: ListView.builder(
        itemCount: attendanceData.length,
        itemBuilder: (context, index) {
          final item = attendanceData[index];
          double percentage = (item['present'] / item['total']) * 100;

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(item['subject']),
              subtitle: Text(
                  '${item['present']} / ${item['total']} classes attended'),
              trailing: Text('${percentage.toStringAsFixed(1)}%'),
            ),
          );
        },
      ),
    );
  }
}