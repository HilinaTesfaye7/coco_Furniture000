import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Whishlist()));

class Whishlist extends StatefulWidget {
  const Whishlist({super.key});

  @override
  State<Whishlist> createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<Whishlist> {
  int _selectedIndex = 1; // Default to Cart tab

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Wishlist',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // The Cart Icon
            Icon(
              Icons.favorite,
              size: 100,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 20),
            // The Empty Message
            Text(
              'Your wishlist is empty',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
