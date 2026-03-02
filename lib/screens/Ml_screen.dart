import 'package:flutter/material.dart';

class PricePredictorSimple extends StatefulWidget {
  const PricePredictorSimple({super.key});

  @override
  State<PricePredictorSimple> createState() => _PricePredictorSimpleState();
}

class _PricePredictorSimpleState extends State<PricePredictorSimple> {
  String category = "Electronics";
  String condition = "Brand New";

  TextEditingController age = TextEditingController();
  TextEditingController price = TextEditingController();

  double popularity = 5;
  double predicted = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Price Predictor"),
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// -------------- TOP CARD -----------------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3A7BD5), Color(0xFF8E2DE2)],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_graph, size: 40, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    "Smart Pricing with ML",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Predict the best selling price",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "Item Details",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            /// -------------- CATEGORY DROPDOWN ------------
            const Text("Product Category"),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButton(
                value: category,
                isExpanded: true,
                underline: Container(),
                items: ["Electronics", "Fashion", "Mobiles", "Sports"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) {
                  setState(() => category = value!);
                },
              ),
            ),

            const SizedBox(height: 15),

            /// -------------- CONDITION DROPDOWN ------------
            const Text("Condition"),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButton(
                value: condition,
                isExpanded: true,
                underline: Container(),
                items: ["Brand New", "Like New", "Used", "Old"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) {
                  setState(() => condition = value!);
                },
              ),
            ),

            const SizedBox(height: 15),

            /// -------------- AGE INPUT ------------
            const Text("Age (months)"),
            TextField(
              controller: age,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "e.g. 6",
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// -------------- ORIGINAL PRICE INPUT ------------
            const Text("Original Price (₹)"),
            TextField(
              controller: price,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "e.g. 5000",
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// -------------- POPULARITY SLIDER ------------
            const Text("Brand Popularity (1–10)"),
            Slider(
              min: 1,
              max: 10,
              value: popularity,
              onChanged: (v) => setState(() => popularity = v),
            ),

            const SizedBox(height: 20),

            /// -------------- PREDICT BUTTON ------------
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                setState(() {
                  final a = double.tryParse(age.text) ?? 0;
                  final p = double.tryParse(price.text) ?? 0;

                  predicted = (p * 0.7) - (a * 2) + (popularity * 5);
                  if (predicted < 0) predicted = 0;
                });
              },
              child: const Text(
                "Calculate Price",
                style: TextStyle(fontSize: 17, color: Colors.white),
              ),
            ),

            const SizedBox(height: 25),

            /// -------------- RESULT BOX ------------
            if (predicted > 0)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.green.shade400,
                ),
                child: Column(
                  children: [
                    const Text(
                      "Predicted Selling Price",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "₹${predicted.toStringAsFixed(0)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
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
