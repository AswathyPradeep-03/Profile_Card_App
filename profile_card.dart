import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2FA),
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: const ProfileCard(),
          ),
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Cartoon Style Avatar
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFFCE4EC),
              child: Icon(
                Icons.face_3_rounded,
                size: 85,
                color: Color(0xFFE91E63),
              ),
            ),

            const SizedBox(height: 16),

            // Name
            const Text(
              'Aswathy P',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 6),

            // Role
            const Text(
              'Computer Science Student',
              style: TextStyle(fontSize: 15, color: Colors.indigo),
            ),

            const SizedBox(height: 20),

            const Divider(),

            const SizedBox(height: 10),

            // Email
            const ContactRow(icon: Icons.email, text: 'aswathy03.p@gmail.com'),

            // Phone
            const ContactRow(icon: Icons.phone, text: '+91 90000 00000'),

            // Location
            const ContactRow(
              icon: Icons.location_on,
              text: 'Tamil Nadu, India',
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable Contact Row Widget
class ContactRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const ContactRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 21, color: Colors.indigo),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
