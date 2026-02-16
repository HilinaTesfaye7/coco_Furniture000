import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: NotificationSettingsPage()));

class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State<NotificationSettingsPage> createState() =>
      _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  // State variables for the toggles
  bool pushNotify = true;
  bool emailNotify = true;
  bool orderUpdates = true;
  bool promotions = true;
  bool newArrivals = true;
  bool deliveryStatus = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          'Notifications',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildHeader('Settings'),
          _buildToggleTile(
            'Push Notifications',
            'Receive push notifications',
            pushNotify,
            (val) => setState(() => pushNotify = val),
          ),
          _buildToggleTile(
            'Email Notifications',
            'Receive email notifications',
            emailNotify,
            (val) => setState(() => emailNotify = val),
          ),
          const Divider(height: 32, thickness: 1, color: Color(0xFFEEEEEE)),
          _buildHeader('Notification Types'),
          _buildToggleTile(
            'Order Updates',
            'Updates about your orders',
            orderUpdates,
            (val) => setState(() => orderUpdates = val),
          ),
          _buildToggleTile(
            'Promotions',
            'Deals and promotional offers',
            promotions,
            (val) => setState(() => promotions = val),
          ),
          _buildToggleTile(
            'New Arrivals',
            'New products and collections',
            newArrivals,
            (val) => setState(() => newArrivals = val),
          ),
          _buildToggleTile(
            'Delivery Status',
            'Updates about your deliveries',
            deliveryStatus,
            (val) => setState(() => deliveryStatus = val),
          ),
          const Divider(height: 32, thickness: 1, color: Color(0xFFEEEEEE)),
          _buildRecentSection(),
        ],
      ),
    );
  }

  // Helper widget for Section Headers
  Widget _buildHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  // Helper widget for Toggle Rows
  Widget _buildToggleTile(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return SwitchListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[600], fontSize: 13),
      ),
      value: value,
      activeColor: Colors.white,
      activeTrackColor: const Color(
        0xFF005F5F,
      ), // Matching the yellow/orange in the image
      onChanged: onChanged,
    );
  }

  // Helper widget for the bottom section
  Widget _buildRecentSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Recent Notifications',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'Clear All',
              style: TextStyle(color: const Color(0xFF005F5F)),
            ),
          ),
        ],
      ),
    );
  }
}
