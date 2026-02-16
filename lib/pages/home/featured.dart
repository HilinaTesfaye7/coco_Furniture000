import 'package:flutter/material.dart';
import 'package:projectone/pages/home/allproductsdetail.dart';

// Detail page for each product
class ProductDetailPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final String price;
  final String oldPrice;

  const ProductDetailPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.price,
    required this.oldPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(
              image,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  oldPrice,
                  style: const TextStyle(
                    decoration: TextDecoration.lineThrough,
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Featured card widget (no changes needed)
class Featured extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String price;
  final String oldPrice;

  const Featured({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.oldPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      width: 250,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGE
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.asset(
                    image,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const Positioned(
                  top: 10,
                  right: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.favorite_border, color: Colors.grey),
                    radius: 16,
                  ),
                ),
              ],
            ),
          ),
          // TEXT & BUTTON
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
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          oldPrice,
                          style: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          price,
                          style: const TextStyle(
                            color: Color(0xFF005F5F),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF005F5F),
                        borderRadius: BorderRadius.circular(12),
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

// Updated FeaturedListPage with Material + InkWell for navigation
class FeaturedListPage extends StatelessWidget {
  const FeaturedListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final featuredProducts = [
      {
        "image": "images/ads3.png",
        "title": "Wing Chair",
        "subtitle": "Chair",
        "price": "\$159.20",
        "oldPrice": "\$199.00",
      },
      {
        "image": "images/sofa1.jpg",
        "title": "Sofa",
        "subtitle": "Living Room",
        "price": "\$299.99",
        "oldPrice": "\$349.00",
      },
      {
        "image": "images/table1.jpg",
        "title": "Table",
        "subtitle": "Dining",
        "price": "\$120.00",
        "oldPrice": "\$150.00",
      },
      {
        "image": "images/lamp.jpg",
        "title": "Lamp",
        "subtitle": "Decor",
        "price": "\$45.50",
        "oldPrice": "\$60.00",
      },
    ];

    return SizedBox(
      height: 300, // card height
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(16),
        itemCount: featuredProducts.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final product = featuredProducts[index];
          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                // Redirect to product detail page on tap
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductPage()),
                );
              },
              child: Featured(
                image: product["image"]!,
                title: product["title"]!,
                subtitle: product["subtitle"]!,
                price: product["price"]!,
                oldPrice: product["oldPrice"]!,
              ),
            ),
          );
        },
      ),
    );
  }
}
