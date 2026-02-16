import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projectone/pages/home/ads.dart';
import 'package:projectone/pages/home/categories.dart';
import 'package:projectone/pages/home/featured.dart';
import 'package:projectone/pages/home/products.dart';
import 'package:projectone/pages/home/search.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 15.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome,',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                        Text(
                          'Hilu',
                          style: GoogleFonts.montserrat(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF005F5F), // Brand Teal
                          ),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: const Color(0xFF005F5F),
                      backgroundImage: const AssetImage('assets/splash.jpg'),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Search(),
                const SizedBox(height: 15),
                Text(
                  'Categories,',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 10),
                Categories(),
                const SizedBox(height: 10),
                Ads(),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Featured Items',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Colors.grey[500],
                      ),
                    ),
                    Text(
                      'view All',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: const Color(0xFF005F5F),
                      ),
                    ),
                  ],
                ),
                FeaturedListPage(),
                const SizedBox(height: 10),
                Text(
                  'All Products',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 10),
                ProductsListPage(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
