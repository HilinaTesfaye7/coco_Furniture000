import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ProductPage()));

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeaderImage(context),
                    _buildProductDetails(),
                  ],
                ),
              ),
            ),
            _buildAddToCartButton(),
          ],
        ),
      ),
    );
  }

  // ================= HEADER IMAGE =================

  Widget _buildHeaderImage(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 40),
          color: const Color(0xFFF9F9F9),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 250),
                child: Image.asset(
                  "images/ads2.png",
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),

        // 🔙 BACK BUTTON
        Positioned(
          top: 20,
          left: 20,
          child: _circleButton(
            icon: Icons.arrow_back,
            onTap: () => Navigator.pop(context),
          ),
        ),

        // ❤️ FAVORITE BUTTON
        Positioned(
          top: 20,
          right: 20,
          child: _circleButton(
            icon: Icons.favorite_border,
            onTap: () {
              // Add favorite logic here
            },
          ),
        ),
      ],
    );
  }

  // ================= PRODUCT DETAILS =================

  Widget _buildProductDetails() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Text(
                  'Wing Chair',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    '\$199.00',
                    style: TextStyle(
                      decoration: TextDecoration.lineThrough,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    '\$159.20',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF005F5F),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Chair',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          const SizedBox(height: 30),

          const Text(
            'Description',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            'A comfortable wing chair with wooden frame and soft cushioning.',
            style: TextStyle(
              color: Colors.grey,
              height: 1.5,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            'Select Color',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),

          Row(
            children: [
              _colorOption(const Color(0xFFFFD1D1), isSelected: true),
              _colorOption(const Color(0xFFF8BBD0)),
              _colorOption(const Color(0xFFE1BEE7)),
            ],
          ),
        ],
      ),
    );
  }

  // ================= ADD TO CART =================

  Widget _buildAddToCartButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.teal,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Add to Cart',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ================= REUSABLE CIRCLE BUTTON =================

  Widget _circleButton({
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 24, color: Colors.black),
      ),
    );
  }

  // ================= COLOR SELECTOR =================

  Widget _colorOption(Color color, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected
              ? const Color(0xFFFFC107)
              : Colors.transparent,
          width: 2,
        ),
      ),
      child: CircleAvatar(
        backgroundColor: color,
        radius: 18,
      ),
    );
  }
}
