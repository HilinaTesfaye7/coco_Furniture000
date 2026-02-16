import 'package:flutter/material.dart';
import 'package:projectone/pages/home/All.dart';
import 'package:projectone/pages/home/bed.dart';
import 'package:projectone/pages/home/chair.dart';
import 'package:projectone/pages/home/sofa.dart';

void main() => runApp(const MaterialApp(home: Searchdetail()));

class Searchdetail extends StatefulWidget {
  const Searchdetail({super.key});

  @override
  State<Searchdetail> createState() => _SearchdetailState();
}

class _SearchdetailState extends State<Searchdetail> {
  final TextEditingController _searchController = TextEditingController();

  /// 🔹 Handles search input
  void _handleSearch() {
    String text = _searchController.text.toLowerCase();

    if (text.contains("bed")) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const Bed()));
    } else if (text.contains("chair")) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const Chair()));
    } else if (text.contains("sofa")) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const sofa()));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("No results found")));
    }
  }

  /// 🔹 When a chip is clicked, fill search bar and navigate
  void _onChipClicked(String text) {
    _searchController.text = text;
    _handleSearch(); // Optional: immediately navigate
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔎 Search Header
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onSubmitted: (_) => _handleSearch(),
                        decoration: InputDecoration(
                          hintText: 'Search furniture...',
                          prefixIcon: IconButton(
                            icon: const Icon(Icons.search, color: Colors.grey),
                            onPressed: _handleSearch,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// 🟡 Popular Categories
              const Text(
                "Popular Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                childAspectRatio: 1.2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  _buildCategoryCard(context, Icons.grid_view_rounded, "All"),
                  _buildCategoryCard(context, Icons.bed_outlined, "Bed"),
                  _buildCategoryCard(
                    context,
                    Icons.chair_alt_outlined,
                    "Chair",
                  ),
                  _buildCategoryCard(context, Icons.weekend_outlined, "Sofa"),
                  _buildCategoryCard(
                    context,
                    Icons.category_outlined,
                    "Storage",
                  ),
                  _buildCategoryCard(
                    context,
                    Icons.table_restaurant_outlined,
                    "Table",
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// 🔵 Popular Searches
              const Text(
                "Popular Searches",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _buildClickableSearchChip(Icons.chair_outlined, "Chair"),
                  _buildClickableSearchChip(Icons.weekend_outlined, "Sofa Set"),
                  _buildClickableSearchChip(
                    Icons.table_bar_outlined,
                    "Dining Table",
                  ),
                  _buildClickableSearchChip(Icons.bed_outlined, "Bed"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Category Card
  Widget _buildCategoryCard(BuildContext context, IconData icon, String label) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        if (label == "All") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const All()),
          );
        } else if (label == "Bed") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const Bed()),
          );
        } else if (label == "Chair") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const Chair()),
          );
        } else if (label == "Sofa") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const sofa()),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF005F5F), size: 28),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  /// 🔹 Popular Search Chip (clickable wrapper)
  Widget _buildClickableSearchChip(IconData icon, String label) {
    return InkWell(
      onTap: () => _onChipClicked(label),
      borderRadius: BorderRadius.circular(12),
      child: _buildSearchChip(icon, label),
    );
  }

  /// 🔹 Search Chip UI
  Widget _buildSearchChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF005F5F), size: 20),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// 🛏 BED PAGE
////////////////////////////////////////////////////////////

////////////////////////////////////////////////////////////
/// 🪑 CHAIR PAGE
////////////////////////////////////////////////////////////

class ChairPage extends StatelessWidget {
  const ChairPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chair")),
      body: const Center(
        child: Text("Chair Products", style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
