import 'package:flutter/material.dart';

class SosPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final String touristId = ModalRoute.of(context)!.settings.arguments as String? ?? "Unknown";

    return Scaffold(
      appBar: AppBar(title: Text("🚨 SOS Alert")),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
          ),
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text("SOS Sent"),
                content: Text("Tourist ID: $touristId\nTime: ${DateTime.now()}"),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text("OK"))
                ],
              ),
            );
          },
          child: Text("Send SOS", style: TextStyle(fontSize: 22)),
        ),
      ),
    );
  }
}

