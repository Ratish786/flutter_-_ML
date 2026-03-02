import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Seller Dashboard",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===== STAT CARDS =====
            Row(
              children: [
                statCard("\$2,450", "Total Revenue", Colors.blue),
                const SizedBox(width: 12),
                statCard("156", "Total Sales", Colors.green),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                statCard("3.2K", "Total Views", Colors.orange),
                const SizedBox(width: 12),
                statCard("4.8", "Avg Rating", Colors.purple),
              ],
            ),

            const SizedBox(height: 24),

            // ===== SALES OVERVIEW =====
            const Text(
              "Sales Overview",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Container(
              height: 180,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Revenue (Monthly)",
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 12),

                  // Fake Chart
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          "Chart UI",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Jan"),
                      Text("Feb"),
                      Text("Mar"),
                      Text("Apr"),
                      Text("May"),
                      Text("Jun"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ===== TOP PRODUCTS =====
            const Text(
              "Top Performing Items",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            productTile("Wireless Headphones", "\$5,805"),
            productTile("Classic Watch", "\$2,848"),
            productTile("Designer Sunglasses", "\$1,260"),
          ],
        ),
      ),
    );
  }

  // ===== STAT CARD =====
  Widget statCard(String value, String title, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  // ===== PRODUCT TILE =====
  Widget productTile(String name, String amount) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          Text(amount,
              style: const TextStyle(
                  color: Colors.green, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
