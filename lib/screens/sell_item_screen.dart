import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:personel_project/controller/sellitem_controller.dart';

class SellItemScreen extends StatefulWidget {
  const SellItemScreen({super.key});

  @override
  State<SellItemScreen> createState() => _SellItemScreenState();
}

class _SellItemScreenState extends State<SellItemScreen> {
  final sellC = Get.put(SellItemController());

  final ImagePicker _picker = ImagePicker();

  List<File?> images = [null, null, null];

  // String selectedCategory = "Select Category";
  // String selectedCondition = "Brand New";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // ===== APP BAR =====
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Sell Your Item",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      // ===== BODY =====
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== UPLOAD PHOTOS =====
            sectionTitle("Upload Photos"),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: List.generate(3, (index) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => pickImage(index),
                      child: Container(
                        margin: EdgeInsets.only(right: index == 2 ? 0 : 12),
                        height: 90,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: images[index] == null
                            ? const Icon(Icons.add, color: Colors.grey)
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(
                                  images[index]!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 6),
            const Text(
              "Add up to 8 photos. First photo will be the cover image.",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),

            const SizedBox(height: 20),

            // ===== TITLE =====
            sectionTitle("Title"),
            inputBox(
              "e.g., Premium Wireless Headphones",
              controller: sellC.titleController,
            ),

            const SizedBox(height: 16),

            // ===== CATEGORY =====
            sectionTitle("Category"),
            Obx(
              () => dropdownBox(sellC.category.value, [
                "Select Category",
                "Electronics",
                "Fashion",
                "Home",
                "Other",
              ], (v) => sellC.category.value = v!),
            ),

            const SizedBox(height: 16),

            // ===== DESCRIPTION =====
            sectionTitle("Description"),
            textArea("Describe your item in detail..."),

            const SizedBox(height: 16),

            // ===== PRICE & CONDITION =====
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sectionTitle("Price (\$)"),
                      inputBox(
                        "0.00",
                        keyboard: TextInputType.number,
                        controller: sellC.priceController,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sectionTitle("Condition"),
                      Obx(
                        () => dropdownBox(sellC.condition.value, [
                          "Brand New",
                          "Used",
                          "Refurbished",
                        ], (v) => sellC.condition.value = v!),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ===== AI BUTTON =====
            actionButton(
              "Use AI Price Predictor",
              gradient: true,
              color: Colors.transparent,
            ),

            const SizedBox(height: 12),

            // ===== POST BUTTON =====
            GestureDetector(
              onTap: () => sellC.sellData(),
              child: actionButton(
                "Post Item",
                gradient: false,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ===== IMAGE PICKER =====
  Future<void> pickImage(int index) async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        images[index] = File(picked.path);
      });
    }
  }

  // ===== SECTION TITLE =====
  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }

  // ===== INPUT BOX =====
  Widget inputBox(
    String hint, {
    TextInputType keyboard = TextInputType.text,
    TextEditingController? controller,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  // ===== TEXT AREA =====
  Widget textArea(String hint) {
    return TextFormField(
      controller: sellC.descriptionController,
      maxLines: 4,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.all(12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  // ===== DROPDOWN =====
  Widget dropdownBox(
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ===== BUTTON =====
  Widget actionButton(
    String text, {
    required bool gradient,
    required Color color,
  }) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: gradient ? null : color,
        gradient: gradient
            ? const LinearGradient(
                colors: [Color(0xff8e44ad), Color(0xff4e73df)],
              )
            : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
