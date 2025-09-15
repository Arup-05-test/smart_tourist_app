import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final String touristId = ModalRoute.of(context)!.settings.arguments as String? ?? "Unknown";

    return Scaffold(
      appBar: AppBar(
        title: Text("Smart Tourist Safety"),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.lightBlueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [

              // Tourist ID Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade400, Colors.blue.shade200],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Tourist Digital ID",
                          style: TextStyle(fontSize: 16, color: Colors.white70)),
                      SizedBox(height: 8),
                      Text(touristId,
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30),

              // Grid Features
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                children: [
                  _buildFeatureCard(
                    context,
                    icon: Icons.location_on,
                    title: "Location",
                    color: Colors.green,
                    onTap: () {
                      // TODO: integrate geolocator
                    },
                  ),
                  _buildFeatureCard(
                    context,
                    icon: Icons.emergency,
                    title: "SOS Alert",
                    color: Colors.red,
                    onTap: () {
                      Navigator.pushNamed(context, '/sos', arguments: touristId);
                    },
                  ),
                  _buildFeatureCard(
                    context,
                    icon: Icons.person,
                    title: "Profile",
                    color: Colors.blue,
                    onTap: () {
                      Navigator.pushNamed(context, '/profile', arguments: touristId);
                    },
                  ),
                  _buildFeatureCard(
                    context,
                    icon: Icons.contact_phone,
                    title: "Emergency Contacts",
                    color: Colors.orange,
                    onTap: () {
                      // TODO: future emergency contacts page
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        selectedItemColor: Colors.blue,
        onTap: (index) {
          if (index == 2) {
            Navigator.pushNamed(context, '/profile', arguments: touristId);
          }
        },
      ),
    );
  }

  // 🔹 Feature Card Builder
  Widget _buildFeatureCard(BuildContext context,
      {required IconData icon,
      required String title,
      required Color color,
      required Function() onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: color.withOpacity(0.1),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 40, color: color),
                SizedBox(height: 10),
                Text(title,
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600, color: color)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
