import 'package:flutter/material.dart';

class AccountInfoPage extends StatelessWidget {
  const AccountInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = const Color(0xFF005F5F); // Mustard Yellow

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Account Information',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Edit', 
              style: TextStyle(color: const Color(0xFF005F5F), fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Image Section
            Center(
              child: Container(
                padding: const EdgeInsets.all(4), // Border gap
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.blue.shade200, width: 2),
                ),
                child: const CircleAvatar(
                  radius: 60,
                  backgroundColor: Color(0xFFE0E0E0),
                  backgroundImage: AssetImage('assets/profile_placeholder.png'), // Replace with your asset
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Read-only Information Fields
            _infoField('Full Name', 'hdb'),
            _infoField('Email', 'hdb@gmail.com'),
            _infoField('Phone Number', 'Enter your phone number', isPlaceholder: true),

            const SizedBox(height: 10),

            // Account Status Card
            _statusCard(
              icon: Icons.check_circle,
              iconColor: Colors.green,
              backgroundColor: const Color(0xFFF0F9F0),
              label: 'Account Status',
              value: 'Active',
              valueColor: Colors.green,
            ),

            const SizedBox(height: 16),

            // Member Since Card
            _statusCard(
              icon: Icons.calendar_today,
              iconColor: primaryColor,
              backgroundColor: Colors.white,
              label: 'Member Since',
              value: '2/2026',
              valueColor: primaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoField(String label, String value, {bool isPlaceholder = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.grey)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F8F8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                color: isPlaceholder ? Colors.grey.shade400 : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusCard({
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required String label,
    required String value,
    required Color valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 30),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(color: valueColor, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}