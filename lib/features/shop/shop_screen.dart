import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../explore/explore_screen.dart';
import '../cart/cart_screen.dart';
import '../orders/orders_screen.dart';
import '../account/account_screen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _cartItems = [
    {
      'name': 'Red Apple',
      'weight': '1kg,priceg',
      'price': '\$ 4,99',
      'image': 'assets/images/apple.jpg',
      'quantity': 2,
    },
    {
      'name': 'Orginal Banana',
      'weight': '1kg,priceg',
      'price': '\$ 5,99',
      'image': 'assets/images/banana.jpg',
      'quantity': 2,
    },
  ];
  final List<Map<String, dynamic>> _orderItems = [
    {
      'name': 'Fresh Fish',
      'weight': '1kg',
      'price': '\$ 9.99',
      'image': 'assets/images/fish.jpg',
    },
    {
      'name': 'Chocolate Cake',
      'weight': '1 pcs',
      'price': '\$ 4.50',
      'image': 'assets/images/avocado.jpg',
    },
  ];

  void _onAddToCart(Map<String, dynamic> item) {
    setState(() {
      final existingIndex = _cartItems.indexWhere(
        (c) => c['name'] == item['name'],
      );
      if (existingIndex >= 0) {
        _cartItems[existingIndex]['quantity']++;
      } else {
        _cartItems.add({
          'name': item['name'],
          'weight': item['weight'],
          'price': item['price'],
          'image': item['image'],
          'quantity': 1,
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(
        cartItems: _cartItems,
        onAddToCart: _onAddToCart,
        onSeeAll: () => setState(() => _currentIndex = 1),
      ),
      const ExploreScreen(),
      CartScreen(
        cartItems: _cartItems,
        onShopNow: () => setState(() => _currentIndex = 0),
      ),
      OrdersScreen(orderItems: _orderItems, onAddToCart: _onAddToCart),
      const AccountScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      //to change body based on the index
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFD48166),
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          //rebuild
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Shop',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
