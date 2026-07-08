import 'package:flutter/material.dart';

class OrdersScreen extends StatefulWidget {
  final List<Map<String, dynamic>> orderItems;
  final Function(Map<String, dynamic>) onAddToCart;

  const OrdersScreen({
    super.key,
    required this.orderItems,
    required this.onAddToCart,
  });

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final List<Map<String, dynamic>> historyOrders = [
    {
      'id': '#345',
      'status': 'Delivered',
      'date': 'October 26, 2026',
      'price': '\$700',
      'statusColor': Colors.green,
    },
    {
      'id': '#346',
      'status': 'Cancelled',
      'date': 'October 14, 2026',
      'price': '\$452',
      'statusColor': Colors.redAccent,
    },
    {
      'id': '#347',
      'status': 'Delivered',
      'date': 'July 26, 2025',
      'price': '\$281',
      'statusColor': Colors.green,
    },
  ];
  final List<Map<String, dynamic>> ongoingOrders = [
    {
      'id': '#348',
      'status': 'will reach on july 8',
      'date': 'July 7, 2026',
      'price': '\$400',
      'statusColor': Colors.blueAccent,
    },
    {
      'id': '#349',
      'status': 'Delivered',
      'date': 'July 3, 2026',
      'price': '\$281',
      'statusColor': Colors.green,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF6D3805)),
          ),
          title: const Text(
            'Orders',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6D3805),
            ),
          ),
          bottom: const TabBar(
            indicatorColor: Color(0xFFD48166),
            indicatorWeight: 3,
            labelColor: Color(0xFFD48166),
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: 'Ongoing'),
              Tab(text: 'History'),
            ],
          ),
        ),
        body: TabBarView(children: [_buildOngoingTab(), _buildHistoryTab()]),
      ),
    );
  }

  Widget _buildOngoingTab() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: ongoingOrders.length,
      separatorBuilder: (context, index) => const Divider(height: 32),
      itemBuilder: (context, index) {
        final order = ongoingOrders[index];
        return Row(
          children: [
            Image.asset(
              'assets/images/bag.png',
              width: 50,
              height: 50,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order ${order['id']}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6D3805),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order['status'],
                    style: TextStyle(
                      fontSize: 14,
                      color: order['statusColor'],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order['date'],
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Text(
              order['price'],
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF9900),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHistoryTab() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: historyOrders.length,
      separatorBuilder: (context, index) => const Divider(height: 32),
      itemBuilder: (context, index) {
        final order = historyOrders[index];
        return Row(
          children: [
            Image.asset(
              'assets/images/bag.png',
              width: 50,
              height: 50,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order ${order['id']}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6D3805),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order['status'],
                    style: TextStyle(
                      fontSize: 14,
                      color: order['statusColor'],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order['date'],
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Text(
              order['price'],
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF9900),
              ),
            ),
          ],
        );
      },
    );
  }
}
