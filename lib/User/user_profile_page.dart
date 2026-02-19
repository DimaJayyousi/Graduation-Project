import 'package:flutter/material.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: const Color(0xff5A4634),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Column(
        children: [
          // Top Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 30),
            decoration: const BoxDecoration(
              color: Color(0xff5A4634),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                // Profile Image
                const CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 50, color: Color(0xff5A4634)),
                ),

                const SizedBox(height: 12),

                // Name
                const Text(
                  "user",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                // Email
                const Text(
                  "user@email.com",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Profile Options
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _profileTile(Icons.person_outline, "Edit Profile", () {}),
                _profileTile(Icons.directions_car_outlined, "My Trips", () {}),
                _profileTile(Icons.favorite_border, "Saved Trips", () {}),
                _profileTile(Icons.settings_outlined, "Settings", () {}),
                _profileTile(Icons.help_outline, "Help & Support", () {}),

                const SizedBox(height: 10),

                _profileTile(
                  Icons.logout,
                  "Logout",
                  () {},
                  color: Colors.red,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _profileTile(IconData icon, String title, VoidCallback onTap,
      {Color color = Colors.black}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
