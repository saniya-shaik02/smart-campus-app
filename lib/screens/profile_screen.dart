import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 20),
            const Text("Student Name", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            const Text("Email: student@example.com"),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.school),
              title: const Text("Roll Number"),
              subtitle: const Text("CS2026001"),
            ),
            ListTile(
              leading: const Icon(Icons.class_),
              title: const Text("Class"),
              subtitle: const Text("B.Tech CSE 2nd Year"),
            ),
          ],
        ),
      ),
    );
  }
}