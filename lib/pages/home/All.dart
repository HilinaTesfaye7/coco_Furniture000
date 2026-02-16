import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: All()));

class All extends StatelessWidget {
  const All({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Search Bar Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      // or 200 for bigger
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: 'All Categories',
                          icon: Icon(Icons.search, color: Colors.black54),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2. Product Grid
            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                crossAxisCount: 2,
                childAspectRatio: 0.55,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                children: const [
                  ProductCard(
                    title: "Queen Bed",
                    category: "Bed",
                    price: 639.20,
                    oldPrice: 799.00,
                    imageUrl: 'images/bed1.jpg',
                  ),
                  ProductCard(
                    title: "Single Bed",
                    category: "Bed",
                    price: 499.00,
                    imageUrl: 'images/bed2.jpg',
                  ),
                  ProductCard(
                    title: "Queen Bed",
                    category: "Bed",
                    price: 639.20,
                    oldPrice: 799.00,
                    imageUrl: 'images/bed1.jpg',
                  ),
                  ProductCard(
                    title: "Single Bed",
                    category: "Bed",
                    price: 499.00,
                    imageUrl: 'images/bed2.jpg',
                  ),
                  ProductCard(
                    title: "Queen Bed",
                    category: "Bed",
                    price: 639.20,
                    oldPrice: 799.00,
                    imageUrl: 'images/bed1.jpg',
                  ),
                  ProductCard(
                    title: "Single Bed",
                    category: "Bed",
                    price: 499.00,
                    imageUrl: 'images/bed2.jpg',
                  ),
                  ProductCard(
                    title: "Queen Bed",
                    category: "Bed",
                    price: 639.20,
                    oldPrice: 799.00,
                    imageUrl: 'images/bed1.jpg',
                  ),
                  ProductCard(
                    title: "Single Bed",
                    category: "Bed",
                    price: 499.00,
                    imageUrl: 'images/bed2.jpg',
                  ),
                  ProductCard(
                    title: "Queen Bed",
                    category: "Bed",
                    price: 639.20,
                    oldPrice: 799.00,
                    imageUrl: 'images/bed1.jpg',
                  ),
                  ProductCard(
                    title: "Single Bed",
                    category: "Bed",
                    price: 499.00,
                    imageUrl: 'images/bed2.jpg',
                  ),
                  ProductCard(
                    title: "Queen Bed",
                    category: "Bed",
                    price: 639.20,
                    oldPrice: 799.00,
                    imageUrl: 'images/bed1.jpg',
                  ),
                  ProductCard(
                    title: "Single Bed",
                    category: "Bed",
                    price: 499.00,
                    imageUrl: 'images/bed2.jpg',
                  ),
                  ProductCard(
                    title: "Queen Bed",
                    category: "Bed",
                    price: 639.20,
                    oldPrice: 799.00,
                    imageUrl: 'images/bed1.jpg',
                  ),
                  ProductCard(
                    title: "Single Bed",
                    category: "Bed",
                    price: 499.00,
                    imageUrl: 'images/bed2.jpg',
                  ),
                  ProductCard(
                    title: "Queen Bed",
                    category: "Bed",
                    price: 639.20,
                    oldPrice: 799.00,
                    imageUrl: 'images/bed1.jpg',
                  ),
                  ProductCard(
                    title: "Single Bed",
                    category: "Bed",
                    price: 499.00,
                    imageUrl: 'images/bed2.jpg',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String title;
  final String category;
  final double price;
  final double? oldPrice;
  final String imageUrl;

  const ProductCard({
    super.key,
    required this.title,
    required this.category,
    required this.price,
    required this.imageUrl,
    this.oldPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section with Wishlist Button
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.asset(
                  imageUrl,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 18,
                  child: Icon(
                    Icons.favorite_border,
                    color: Colors.grey[400],
                    size: 20,
                  ),
                ),
              ),
            ],
          ),

          // Details Section
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  category,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (oldPrice != null)
                          Text(
                            "\$$oldPrice",
                            style: const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        Text(
                          "\$$price",
                          style: const TextStyle(
                            color: const Color(0xFF005F5F),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    // Add to Cart Button
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF005F5F),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
