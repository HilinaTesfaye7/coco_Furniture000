import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: AboutUsPage()));

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Custom yellow color from the screenshots
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F7),
      appBar: AppBar(
     leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "About Us",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Logo Section
            CircleAvatar(
              radius: 60,
              backgroundColor:  const Color(0xFF005F5F),
              child: const Icon(
                Icons.chair_outlined,
                size: 60,
                color:  const Color(0xFF005F5F)
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Furniture Shop",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color:  const Color(0xFF005F5F),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Your one-stop destination for premium furniture",
              style: TextStyle(color: Colors.grey, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            // Mission Section
            _buildSectionTitle("Our Mission"),
            const SizedBox(height: 12),
            const Text(
              "To provide high-quality, stylish, and affordable furniture that transforms houses into homes. We believe everyone deserves to live in a space they love.",
              style: TextStyle(color: Colors.grey, height: 1.5, fontSize: 15),
            ),
            const SizedBox(height: 40),

            // Values Section
            _buildSectionTitle("Our Values"),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.85,
              children: const [
                ValueCard(
                  icon: Icons.verified_outlined,
                  title: "Quality",
                  desc: "We never compromise on the quality of our products",
                ),
                ValueCard(
                  icon: Icons.architecture,
                  title: "Design",
                  desc: "Every piece is crafted with attention to detail",
                ),
                //   ValueCard(icon: Icons.le, title: "Sustainability", desc: "We care about the environment and use sustainable materials"),
                ValueCard(
                  icon: Icons.support_agent,
                  title: "Service",
                  desc: "Customer satisfaction is our top priority",
                ),
              ],
            ),
            const SizedBox(height: 40),

            // Team Section
            _buildSectionTitle("Our Team"),
            const SizedBox(height: 12),
            const Text(
              "We are a team of passionate designers, craftsmen, and customer service professionals dedicated to bringing you the best furniture shopping experience.",
              style: TextStyle(color: Colors.grey, height: 1.5, fontSize: 15),
            ),
            const SizedBox(height: 40),

            // Connect Section
            _buildSectionTitle("Connect With Us"),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSocialIcon(Icons.facebook, "Facebook",  const Color(0xFF005F5F)),
                _buildSocialIcon(
                  Icons.camera_alt_outlined,
                  "Instagram",
                  const Color(0xFF005F5F),
                ),
                _buildSocialIcon(Icons.phone_outlined, "Contact",  const Color(0xFF005F5F)),
                _buildSocialIcon(Icons.mail_outline, "Email",  const Color(0xFF005F5F)),
              ],
            ),
            const SizedBox(height: 50),

            // Footer
            const Text("Version 1.0.0", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            const Text(
              "© 2024 Furniture Shop. All rights reserved.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Privacy Policy",
                  style: TextStyle(
                    color:  const Color(0xFF005F5F),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text("•"),
                ),
                Text(
                  "Terms of Service",
                  style: TextStyle(
                    color: const Color(0xFF005F5F),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    );
  }
}

class ValueCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const ValueCard({
    super.key,
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color:  const Color(0xFF005F5F), size: 35),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
