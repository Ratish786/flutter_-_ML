// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:personel_project/component/bottom_tab.dart';
import 'package:personel_project/controller/sellitem_controller.dart';
import 'package:personel_project/screens/Ml_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final sellC = Get.put(SellItemController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Title Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Resell Pro",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Text("JD", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Search bar
            TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search products, brands...",
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Category chips
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _chip("All Categories", true),
                  _chip("Electronics", false),
                  _chip("Fashion", false),
                  _chip("Home & Garden", false),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // AI Price Predictor Card
            Container(
              height: 170,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF3A7BD5), Color(0xFF8E2DE2)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "AI Price Predictor",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Get optimal pricing for your items",
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PricePredictorSimple(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                        ),
                        child: const Text("Try Now"),
                      ),
                    ],
                  ),
                  Icon(Icons.auto_graph, size: 60, color: Colors.white),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Featured Items title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Featured Items",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                TextButton(onPressed: () {}, child: const Text("View All")),
              ],
            ),

            const SizedBox(height: 10),

            // Featured Products Grid
            Obx(() {
              if (sellC.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              if (sellC.itemsList.isEmpty) {
                return Center(child: Text("No items found"));
              }

              return GridView.builder(
                itemCount: sellC.itemsList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.70,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                itemBuilder: (context, index) {
                  final item = sellC.itemsList[index];
                  return _productCard(item);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  // Category Chip Widget
  Widget _chip(String label, bool selected) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.blue : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(color: selected ? Colors.white : Colors.black),
      ),
    );
  }

  // Product Card
  Widget _productCard(SellItemModel item) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔥 Product Image (use ONLY first image)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              item.images.isNotEmpty ? item.images[0] : "",
              height: 110,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 5),

          Text(item.category, style: TextStyle(color: Colors.grey)),

          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "₹${item.price}",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              Icon(Icons.add_circle, color: Colors.blue, size: 28),
            ],
          ),
        ],
      ),
    );
  }
}
