import 'package:flutter/material.dart';
import 'package:projectone/pages/profile/aboutus.dart';
import 'package:projectone/pages/profile/myaddress.dart';
import 'package:projectone/pages/profile/myorders.dart';
import 'package:projectone/pages/profile/notfication.dart';
import 'package:projectone/pages/profile/payment.dart';
import 'package:projectone/pages/profile/promo.dart';
import 'package:projectone/pages/profile/signout.dart';

void main() => runApp(const MaterialApp(home: Profile()));

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // --- Profile Image Section ---
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundColor: Color(0xFF81D4FA), // Light blue background
                    child: Icon(
                      Icons.person,
                      size: 80,
                      color: Color(0xFF283593),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: const Color(0xFF005F5F),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'sgsgw',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text('sgsgw@svs.gsg', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),

            // --- Stats Row ---
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _StatItem(label: 'Orders', count: '3'),
                _StatItem(label: 'Cart', count: '0'),
                _StatItem(label: 'Wishlist', count: '0'),
              ],
            ),
            const SizedBox(height: 40),

            // --- Menu Items ---
            _ProfileMenuItem(
              icon: Icons.shopping_bag_outlined,
              title: 'My Orders',
              subtitle: 'View your order history',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyOrdersPage()),
                );
              },
            ),
            _ProfileMenuItem(
              icon: Icons.location_on_outlined,
              title: 'Shipping Address',
              subtitle: 'Manage delivery addresses',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShippingAddressesPage(),
                  ),
                );
              },
            ),
            _ProfileMenuItem(
              icon: Icons.credit_card_outlined,
              title: 'Payment Methods',
              subtitle: 'Manage your payment options',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentMethodsScreen(),
                  ),
                );
              },
            ),
            // _ProfileMenuItem(
            //   icon: Icons.local_offer_outlined,
            //   title: 'Promo Codes',
            //   subtitle: 'view available discount',
            //   onTap: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => PromoApp()),
            //     );
            //   },
            // ),
            _ProfileMenuItem(
              icon: Icons.notifications_none_outlined,
              title: 'Notfication',
              subtitle: 'customize notfication setting',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NotificationSettingsPage(),
                  ),
                );
              },
            ),
            _ProfileMenuItem(
              icon: Icons.info_outline,
              title: 'About us',
              subtitle: 'learn more about our company',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutUsPage()),
                );
              },
            ),
            _ProfileMenuItem(
              icon: Icons.logout,
              title: 'Sign out',
              subtitle: 'signout of your account',
              onTap: () {
                showDialog(
                  context: context,
                  barrierDismissible: true, // Allows tapping outside to close
                  barrierColor:
                      Colors
                          .black54, // This creates the "dimmed" effect over your profile
                  builder: (BuildContext context) {
                    return const SignOutDialog();
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Custom widget for the Orders/Cart/Wishlist counters
class _StatItem extends StatelessWidget {
  final String label, count;
  const _StatItem({required this.label, required this.count});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF005F5F),
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 16)),
      ],
    );
  }
}

// Custom widget for the list options
class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF005F5F),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
      ),
    );
  }
}
