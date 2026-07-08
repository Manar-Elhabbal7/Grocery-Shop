import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>>? cartItems;
  final Function(Map<String, dynamic>) onAddToCart;
  final VoidCallback onSeeAll;

  const HomeScreen({
    super.key,
    this.cartItems,
    required this.onAddToCart,
    required this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/images/grocery.png',
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              _buildSectionHeader('Categories', onSeeAll),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryItem(
                      'Fruits',
                      'assets/images/fruits.jpg',
                      const Color(0xFFE6E2FF),
                    ),
                    _buildCategoryItem(
                      'Vegetables',
                      'assets/images/vegetables.jpg',
                      const Color(0xFFFFE9E5),
                    ),
                    _buildCategoryItem(
                      'Meat',
                      'assets/images/meat.jpg',
                      const Color(0xFFFEE1ED),
                    ),
                    _buildCategoryItem(
                      'Fish',
                      'assets/images/fish.jpg',
                      const Color(0xFFFFE6E6),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              _buildSectionHeader('Popular Deals', () {}),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildProductItem(
                      context,
                      'Red Apple',
                      '1kg,priceg',
                      '\$ 4,99',
                      'assets/images/apple.jpg',
                    ),
                    _buildProductItem(
                      context,
                      'Orginal Banana',
                      '1kg,priceg',
                      '\$ 5,99',
                      'assets/images/banana.jpg',
                    ),
                    _buildProductItem(
                      context,
                      'Avocado',
                      '1 pcs,',
                      '\$ 4,6',
                      'assets/images/avocado.jpg',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onSeeAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.secondary,
          ),
        ),
        TextButton(
          onPressed: onSeeAll,
          child: const Text(
            'See All',
            style: TextStyle(color: AppColors.primary, fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryItem(String title, String imagePath, Color bgColor) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            padding: const EdgeInsets.all(15),
            child: Image.asset(imagePath, fit: BoxFit.contain),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.secondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductItem(
    BuildContext context,
    String name,
    String weight,
    String price,
    String imagePath,
  ) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 15, bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Image.asset(imagePath, height: 90, fit: BoxFit.contain),
          ),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.secondary,
            ),
          ),
          Text(
            weight,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  price,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF9900),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: () {
                  onAddToCart({
                    'name': name,
                    'weight': weight,
                    'price': price,
                    'image': imagePath,
                  });
                },
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    color: Color(0xFF4CAF50),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
