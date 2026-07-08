import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {
        'title': 'Fruits',
        'image': 'assets/images/fruits.jpg',
        'color': const Color(0xFFE6E2FF),
      },
      {
        'title': 'Vegtables',
        'image': 'assets/images/vegetables.jpg',
        'color': const Color(0xFFFFE9E5),
      },
      {
        'title': 'Meat',
        'image': 'assets/images/meat.jpg',
        'color': const Color(0xFFFEE1ED),
      },
      {
        'title': 'Fish',
        'image': 'assets/images/fish.jpg',
        'color': const Color(0xFFFFE6E6),
      },
      {
        'title': 'Sea food',
        'image': 'assets/images/seafood.jpg',
        'color': const Color(0xFFFFF2D9),
      },
      {
        'title': 'Juice',
        'image': 'assets/images/juice.jpg',
        'color': const Color(0xFFE0F7E9),
      },
      {
        'title': 'Egg & Milk',
        'image': 'assets/images/avocado.jpg',
        'color': const Color(0xFFE6F3FF),
      },
      {
        'title': 'Ice cream',
        'image': 'assets/images/fruits.jpg',
        'color': const Color(0xFFFFE6F9),
      },
      {
        'title': 'Cake',
        'image': 'assets/images/salamon.jpg',
        'color': const Color(0xFFFFF5E6),
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.primary),
        ),
        title: const Text(
          'Categories',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.secondary,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFFF2F3F2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.85,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                      height: 85,
                      width: 85,
                      decoration: BoxDecoration(
                        color: categories[index]['color'],
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(18),
                      child: Image.asset(
                        categories[index]['image'],
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      categories[index]['title'],
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondary,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
