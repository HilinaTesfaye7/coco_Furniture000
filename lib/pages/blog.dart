import 'package:flutter/material.dart';

void main() => runApp(const Blog());

class Blog extends StatelessWidget {
  const Blog({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.amber),
      home: const BlogPage(),
    );
  }
}

class BlogPage extends StatefulWidget {
  const BlogPage({super.key});

  @override
  State<BlogPage> createState() => _BlogPageState();
}

class _BlogPageState extends State<BlogPage> {
  String selectedChip = "Furniture";

  // All blog posts
  final List<Map<String, String>> allBlogs = const [
    {
      'category': 'Furniture',
      'imageUrl':
          'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a',
      'date': '2 days ago',
      'readTime': '5 min read',
      'title': 'How to Choose the Perfect Sofa',
      'description':
          'Learn about different sofa styles, materials, and what to consider when making your choice.',
    },
    {
      'category': 'Interior Design',
      'imageUrl':
          'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4',
      'date': '1 week ago',
      'readTime': '6 min read',
      'title': 'Small Space Living Solutions',
      'description':
          'Tips to maximize space and make small areas comfortable and stylish.',
    },
    {
      'category': 'Interior Design',
      'imageUrl':
          'https://images.unsplash.com/photo-1505691938895-1758d7feb511',
      'date': '3 weeks ago',
      'readTime': '4 min read',
      'title': 'Interior Design Trends 2026',
      'description':
          'Discover upcoming trends that will transform your home interior.',
    },
    {
      'category': 'Living Room',
      'imageUrl':
          'https://images.unsplash.com/photo-1493666438817-866a91353ca9',
      'date': '5 days ago',
      'readTime': '7 min read',
      'title': 'Cozy Living Room Ideas',
      'description':
          'Create a warm and inviting living room with these design tips.',
    },
  ];

  List<Map<String, String>> get filteredBlogs {
    if (selectedChip.isEmpty) return allBlogs;
    return allBlogs.where((b) => b['category'] == selectedChip).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          children: [
            const Text(
              'Blog',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Get inspired with furniture tips & trends',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 24),

            // Popular Topics Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Popular Topics',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      selectedChip = '';
                    });
                  },
                  child: const Text(
                    'Clear Filter',
                    style: TextStyle(color: const Color(0xFF005F5F)),
                  ),
                ),
              ],
            ),

            // Filter Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildChip("2024"),
                  _buildChip("Furniture"),
                  _buildChip("Interior Design"),
                  _buildChip("Living Room"),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Blog Cards
            ...filteredBlogs.map((blog) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: BlogCard(
                  imageUrl: blog['imageUrl']!,
                  date: blog['date']!,
                  readTime: blog['readTime']!,
                  title: blog['title']!,
                  description: blog['description']!,
                  onReadMore: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => BlogDetailPage(
                              title: blog['title']!,
                              date: blog['date']!,
                              readTime: blog['readTime']!,
                              imageUrl: blog['imageUrl']!,
                              content:
                                  blog['description']! +
                                  "\n\nThis is the extended content for the blog post. You can add more paragraphs, images, or tips here.",
                            ),
                      ),
                    );
                  },
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    final bool isSelected = selectedChip == label;
    return Container(
      margin: const EdgeInsets.only(right: 10),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (bool value) {
          setState(() {
            selectedChip = value ? label : '';
          });
        },
        backgroundColor: Colors.white,
        selectedColor: const Color(0xFF005F5F),
        checkmarkColor: const Color(0xFF005F5F),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
          side: BorderSide(
            color: isSelected ? const Color(0xFF005F5F) : Colors.grey.shade300,
          ),
        ),
      ),
    );
  }
}

class BlogCard extends StatelessWidget {
  final String imageUrl, date, readTime, title, description;
  final VoidCallback onReadMore;
  const BlogCard({
    super.key,
    required this.imageUrl,
    required this.date,
    required this.readTime,
    required this.title,
    required this.description,
    required this.onReadMore,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.network(
              imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$date  •  $readTime',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(color: Colors.grey, height: 1.4),
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: onReadMore,
                  label: const Icon(
                    Icons.arrow_forward,
                    size: 18,
                    color: const Color(0xFF005F5F),
                  ),
                  icon: const Text(
                    'Read More',
                    style: TextStyle(
                      color: const Color(0xFF005F5F),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BlogDetailPage extends StatelessWidget {
  final String title, date, readTime, imageUrl, content;

  const BlogDetailPage({
    super.key,
    required this.title,
    required this.date,
    required this.readTime,
    required this.imageUrl,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  imageUrl,
                  height: 400,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 40,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$date  •  $readTime',
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    content,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black.withOpacity(0.7),
                      height: 1.6,
                    ),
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
