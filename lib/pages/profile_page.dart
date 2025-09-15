import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final String touristId = ModalRoute.of(context)!.settings.arguments as String? ?? "Unknown";

    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(Icons.person, size: 80, color: Colors.blue),
            SizedBox(height: 20),
            Text("Tourist ID: $touristId",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text("Name: Demo User"),
            Text("Nationality: India"),
            SizedBox(height: 40),
            Text("🔒 Blockchain Verified ID Coming Soon",
                style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
