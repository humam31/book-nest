
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final user;

  const HomeScreen({
    super.key,
    required this.user,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  final Color primaryColor = const Color(0xFF6853C7);

  final List<Map<String, dynamic>> books = [
    {
      'title': 'The Silent Forest',
      'author': 'Daniel Brooks',
      'rating': '4.7',
      'saved': true,
    },
    {
      'title': 'The Hidden Forest',
      'author': 'Sonia Riaz',
      'rating': '4.3',
      'saved': false,
    },
    {
      'title': 'The Golden Forest',
      'author': 'Rosa Lin',
      'rating': '5.0',
      'saved': false,
    },
    {
      'title': 'The Last Forest',
      'author': 'Arif Nasir',
      'rating': '4.2',
      'saved': false,
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    List<Map<String, dynamic>> filteredBooks = books.where((book) {
      return book['title']
          .toString()
          .toLowerCase()
          .contains(searchController.text.toLowerCase()) ||
          book['author']
              .toString()
              .toLowerCase()
              .contains(searchController.text.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 28),

              Text(
                'Hello, ${widget.user['name'] }',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF25243A),
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'What will you read today?',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF9292A5),
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: searchController,
                onChanged: (value) {
                },
                decoration: InputDecoration(
                  hintText: 'Search by title or author',
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF9292A5),
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 18,
                    color: Color(0xFF9292A5),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Discover Books',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF25243A),
                ),
              ),

              const SizedBox(height: 10),


            ],
          ),
        ),
      ),
    );
  }
}
