import 'package:flutter/material.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projectone/pages/home/SpecialOfferScreen.dart';
import 'package:projectone/pages/home/categoriesdetail.dart'; // your target page

class Ads extends StatefulWidget {
  const Ads({super.key});

  @override
  State<Ads> createState() => _AdsState();
}

class _AdsState extends State<Ads> {
  final PageController _controller = PageController();
  double _currentIndex = 0;

  // Data for each card
  final List<Map<String, String>> adsData = [
    {
      "title": "Hello,Sunshine!",
      "subtitle": "20% OFF Your",
      "subtitle2": "New Favorites",
      "description": "upgrade your seating for the sunny season",
      "image": "images/ads1.png",
    },
    {
      "title": "Hello,Sunshine!",
      "subtitle": "20% OFF Your",
      "subtitle2": "New Favorites",
      "description": "upgrade your seating for the sunny season",
      "image": "images/ads5.png",
    },
    {
      "title": "Hello, Sunshine!",
      "subtitle": "20% OFF Your",
      "subtitle2": "New Favorites",
      "description": "upgrade your seating for the sunny season",
      "image": "images/ads3.png",
    },
    {
      "title": "Hello, Sunshine!",
      "subtitle": "20% OFF Your",
      "subtitle2": "New Favorites",
      "description": "upgrade your seating for the sunny season",
      "image": "images/ads4.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _controller,
            itemCount: adsData.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index.toDouble();
              });
            },
            itemBuilder: (context, index) {
              final ad = adsData[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SpecialOfferScreen()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          /// Left: Column with 3 texts
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 30,
                                  width: 89,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Colors.white),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    ad["title"]!,
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  ad["subtitle"]!,
                                  style: GoogleFonts.montserrat(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white, // Brand Teal
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  ad["subtitle2"]!,
                                  style: GoogleFonts.montserrat(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white, // Brand Teal
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  ad["description"]!,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// Right: Asset image
                          Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              image: DecorationImage(
                                image: AssetImage(ad["image"]!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        /// Dots indicator
        DotsIndicator(
          dotsCount: adsData.length,
          position: _currentIndex,
          decorator: DotsDecorator(
            activeColor: Colors.teal,
            size: const Size.square(8.0),
            activeSize: const Size(20.0, 8.0),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ),
      ],
    );
  }
}
